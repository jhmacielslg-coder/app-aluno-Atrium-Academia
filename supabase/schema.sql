-- ============================================================================
-- SCHEMA SUPABASE (PostgreSQL + RLS): ATRIUM ACADEMIA — APP DO ALUNO IA
-- Baseado na arquitetura oficial com isolamento via Row Level Security (RLS)
-- ============================================================================

-- 1. EXTENSÕES
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

-- 2. TABELA DE PERFIS DE USUÁRIOS (Extensão de auth.users do Supabase)
CREATE TABLE IF NOT EXISTS public.profiles (
    id UUID PRIMARY KEY REFERENCES auth.users(id) ON DELETE CASCADE,
    full_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    avatar_url TEXT,
    role TEXT NOT NULL DEFAULT 'student' CHECK (role IN ('student', 'trainer', 'admin')),
    cref TEXT, -- Apenas para role = 'trainer'
    phone TEXT,
    objective TEXT DEFAULT 'Hipertrofia & Definição',
    activity_level TEXT DEFAULT 'Moderado',
    water_goal_liters NUMERIC(3, 1) DEFAULT 3.0,
    dietary_restrictions TEXT[] DEFAULT ARRAY['Sem Restrições'],
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- 3. TABELA MESTRA DE EXERCÍCIOS BIOMECÂNICOS (26 Exercícios)
CREATE TABLE IF NOT EXISTS public.exercises (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    slug TEXT UNIQUE NOT NULL,
    name TEXT NOT NULL,
    muscle_group TEXT NOT NULL, -- Peito, Costas, Bíceps, Tríceps, Pernas, Ombros
    primary_muscle TEXT NOT NULL,
    secondary_muscles TEXT[],
    gif_url TEXT NOT NULL,
    thumb_url TEXT NOT NULL,
    default_cadence TEXT DEFAULT 'Tempo 2:0:2',
    default_weight_kg NUMERIC(5, 2) DEFAULT 0,
    default_reps INT DEFAULT 10,
    biomechanical_tips TEXT NOT NULL,
    equipment TEXT, -- Barra, Halteres, Cabo, Máquina, Peso Corporal
    created_at TIMESTAMPTZ DEFAULT NOW()
);

-- 4. TABELA DE FICHAS DE TREINO (Periodização do Aluno)
CREATE TABLE IF NOT EXISTS public.workout_routines (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    student_id UUID NOT NULL REFERENCES public.profiles(id) ON DELETE CASCADE,
    trainer_id UUID NOT NULL REFERENCES public.profiles(id),
    name TEXT NOT NULL, -- Ex: 'Ficha B - Superior & Peitoral'
    split_letter CHAR(1) NOT NULL, -- 'A', 'B', 'C', 'D'
    week_day_target TEXT[], -- ARRAY['Segunda', 'Quinta']
    notes TEXT, -- Orientações técnicas do Treinador Atrium
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- 5. TABELA DE ITENS DA FICHA (Exercícios prescritos na ordem)
CREATE TABLE IF NOT EXISTS public.routine_exercises (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    routine_id UUID NOT NULL REFERENCES public.workout_routines(id) ON DELETE CASCADE,
    exercise_id UUID NOT NULL REFERENCES public.exercises(id) ON DELETE RESTRICT,
    order_index INT NOT NULL DEFAULT 1,
    target_sets INT NOT NULL DEFAULT 4,
    target_reps_min INT NOT NULL DEFAULT 8,
    target_reps_max INT NOT NULL DEFAULT 12,
    suggested_weight_kg NUMERIC(5, 2) DEFAULT 0,
    target_rpe NUMERIC(3, 1) DEFAULT 8.5,
    rest_seconds INT DEFAULT 60,
    cadence TEXT DEFAULT '2:0:2',
    specific_notes TEXT,
    created_at TIMESTAMPTZ DEFAULT NOW()
);

-- 6. TABELA DE HISTÓRICO DE SESSÕES EXECUTADAS
CREATE TABLE IF NOT EXISTS public.workout_sessions (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    student_id UUID NOT NULL REFERENCES public.profiles(id) ON DELETE CASCADE,
    routine_id UUID REFERENCES public.workout_routines(id) ON DELETE SET NULL,
    started_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    finished_at TIMESTAMPTZ,
    duration_minutes INT,
    calories_burned INT DEFAULT 0,
    rpe_general NUMERIC(3, 1),
    feedback_notes TEXT,
    created_at TIMESTAMPTZ DEFAULT NOW()
);

-- 7. TABELA DE LOGS DE SÉRIES EXECUTADAS (Sobrecarga Progressiva)
CREATE TABLE IF NOT EXISTS public.exercise_set_logs (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    session_id UUID NOT NULL REFERENCES public.workout_sessions(id) ON DELETE CASCADE,
    exercise_id UUID NOT NULL REFERENCES public.exercises(id) ON DELETE RESTRICT,
    set_number INT NOT NULL,
    weight_kg NUMERIC(5, 2) NOT NULL,
    reps_completed INT NOT NULL,
    rpe NUMERIC(3, 1),
    created_at TIMESTAMPTZ DEFAULT NOW()
);

-- 8. TABELA DE HISTÓRICO DO CHAT COM ATRIUM IA (GEMINI)
CREATE TABLE IF NOT EXISTS public.ai_chat_messages (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    student_id UUID NOT NULL REFERENCES public.profiles(id) ON DELETE CASCADE,
    sender TEXT NOT NULL CHECK (sender IN ('user', 'ai_assistant')),
    content TEXT NOT NULL,
    context_tokens INT,
    created_at TIMESTAMPTZ DEFAULT NOW()
);

-- ============================================================================
-- POLÍTICAS DE SEGURANÇA RLS (ROW LEVEL SECURITY)
-- ============================================================================
ALTER TABLE public.profiles ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.exercises ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.workout_routines ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.routine_exercises ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.workout_sessions ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.exercise_set_logs ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.ai_chat_messages ENABLE ROW LEVEL SECURITY;

-- Regra 1: Catálogo de exercícios visível para todos os autenticados
CREATE POLICY "Exercícios visíveis para todos"
ON public.exercises FOR SELECT
TO authenticated
USING (true);

-- Regra 2: Aluno visualiza e edita apenas seu próprio perfil
CREATE POLICY "Aluno acessa próprio perfil"
ON public.profiles FOR ALL
TO authenticated
USING (auth.uid() = id);

-- Regra 3: Treinadores e admins da Atrium Academia acessam todos os perfis
CREATE POLICY "Treinador acessa todos os perfis"
ON public.profiles FOR ALL
TO authenticated
USING (
    EXISTS (
        SELECT 1 FROM public.profiles
        WHERE id = auth.uid() AND role IN ('trainer', 'admin')
    )
);

-- Regra 4: Aluno visualiza suas próprias fichas; Treinador gerencia todas
CREATE POLICY "Aluno acessa suas próprias fichas"
ON public.workout_routines FOR SELECT
TO authenticated
USING (student_id = auth.uid() OR trainer_id = auth.uid());

CREATE POLICY "Treinador gerencia fichas dos alunos"
ON public.workout_routines FOR ALL
TO authenticated
USING (
    EXISTS (
        SELECT 1 FROM public.profiles
        WHERE id = auth.uid() AND role IN ('trainer', 'admin')
    )
);

-- Regra 5: Itens das fichas seguem permissão da ficha ou treinador
CREATE POLICY "Acesso aos itens da ficha"
ON public.routine_exercises FOR ALL
TO authenticated
USING (
    EXISTS (
        SELECT 1 FROM public.workout_routines wr
        WHERE wr.id = routine_id AND (wr.student_id = auth.uid() OR wr.trainer_id = auth.uid())
    )
);

-- Regra 6: Sessões e logs privados por aluno
CREATE POLICY "Aluno acessa suas sessões"
ON public.workout_sessions FOR ALL
TO authenticated
USING (student_id = auth.uid());

CREATE POLICY "Aluno acessa logs de séries"
ON public.exercise_set_logs FOR ALL
TO authenticated
USING (
    EXISTS (
        SELECT 1 FROM public.workout_sessions ws
        WHERE ws.id = session_id AND ws.student_id = auth.uid()
    )
);

-- Regra 7: Mensagens de IA privadas por aluno
CREATE POLICY "Aluno acessa apenas seu histórico de chat com IA"
ON public.ai_chat_messages FOR ALL
TO authenticated
USING (student_id = auth.uid());
