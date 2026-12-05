-- ============================================================================
-- SEED OFICIAL: 26 EXERCÍCIOS BIOMECÂNICOS — ATRIUM ACADEMIA
-- ============================================================================

INSERT INTO public.exercises (slug, name, muscle_group, primary_muscle, gif_url, thumb_url, default_cadence, default_weight_kg, default_reps, biomechanical_tips, equipment)
VALUES
-- Peito
('supino_reto_com_barra', 'Supino Reto Barra', 'Peito', 'Peitoral Maior', 'image/exercises/gif/supino_reto_com_barra.gif', 'image/exercises/thumb/supino_reto_com_barra.png', 'Tempo 2:0:2', 94, 8, 'Retraia bem as escápulas e mantenha o cotovelo a 75° do tronco.', 'Barra'),
('supino_inclinado_com_barra', 'Supino Inclinado Barra', 'Peito', 'Peitoral Superior', 'image/exercises/gif/supino_inclinado_com_barra.gif', 'image/exercises/thumb/supino_inclinado_com_barra.png', 'Tempo 3:0:1', 70, 10, 'Banco a 30°-45°. Desça tocando levemente a parte alta do esterno.', 'Barra'),
('crucifixo_reto', 'Crucifixo Reto Halteres', 'Peito', 'Alongamento Peitoral', 'image/exercises/gif/crucifixo_reto.gif', 'image/exercises/thumb/crucifixo_reto.png', 'Tempo 3:1:1', 20, 12, 'Leve flexão nos cotovelos. Foque no estiramento da fáscia na descida.', 'Halteres'),

-- Costas
('pulley_frontal', 'Puxada Frontal Pulley', 'Costas', 'Grande Dorsal', 'image/exercises/gif/pulley_frontal.gif', 'image/exercises/thumb/pulley_frontal.png', 'Tempo 2:0:2', 60, 10, 'Puxe direcionando os cotovelos para os bolsos da calça, peito aberto.', 'Cabo'),
('pulley_atras', 'Puxada Pulley Atrás', 'Costas', 'Dorsais & Romboides', 'image/exercises/gif/pulley_atras.gif', 'image/exercises/thumb/pulley_atras.png', 'Tempo 2:0:2', 55, 10, 'Mantenha tronco ereto sem projetar o pescoço excessivamente à frente.', 'Cabo'),
('remada_baixa', 'Remada Baixa Triângulo', 'Costas', 'Espessura Dorsal', 'image/exercises/gif/remada_baixa.gif', 'image/exercises/thumb/remada_baixa.png', 'Tempo 2:1:2', 65, 10, 'Puxe o triângulo contra o umbigo contraindo os dorsais no final.', 'Cabo'),
('serrote', 'Remada Serrote Unilateral', 'Costas', 'Grande Dorsal Isolado', 'image/exercises/gif/serrote.gif', 'image/exercises/thumb/serrote.png', 'Tempo 2:0:2', 26, 10, 'Coluna paralela ao chão, cotovelo raspando próximo à linha do tronco.', 'Halteres'),
('levantamento_terra', 'Levantamento Terra', 'Costas', 'Cadeia Posterior Total', 'image/exercises/gif/levantamento_terra.gif', 'image/exercises/thumb/levantamento_terra.png', 'Tempo 2:1:1', 110, 6, 'Barra colada nas canelas, coluna neutra e pressão firme dos pés no chão.', 'Barra'),

-- Tríceps
('triceps_testa', 'Tríceps Testa Barra W', 'Tríceps', 'Cabeça Longa & Medial', 'image/exercises/gif/triceps_testa.gif', 'image/exercises/thumb/triceps_testa.png', 'Tempo 3:0:1', 32, 10, 'Cotovelos fixos apontados para o teto sem abrir para as laterais.', 'Barra'),
('corda_cross', 'Tríceps Corda no Cross', 'Tríceps', 'Pico de Contração', 'image/exercises/gif/corda_cross.gif', 'image/exercises/thumb/corda_cross.png', 'Tempo 2:1:2', 25, 12, 'Abra a corda no final da extensão e segure 1 segundo em isometria.', 'Cabo'),
('barra_cross', 'Tríceps Barra no Cross', 'Tríceps', 'Cabeça Lateral Tríceps', 'image/exercises/gif/barra_cross.gif', 'image/exercises/thumb/barra_cross.png', 'Tempo 2:0:2', 35, 10, 'Ombros estáveis e cotovelos travados ao lado das costelas.', 'Cabo'),
('frances_deitado_com_halteres', 'Tríceps Francês Deitado', 'Tríceps', 'Alongamento do Tríceps', 'image/exercises/gif/frances_deitado_com_halteres.gif', 'image/exercises/thumb/frances_deitado_com_halteres.png', 'Tempo 3:0:1', 14, 12, 'Desça os halteres ao lado das orelhas mantendo braços verticais.', 'Halteres'),

-- Bíceps
('rosca_direta_barra_reta', 'Rosca Direta Barra Reta', 'Bíceps', 'Bíceps Braquial', 'image/exercises/gif/rosca_direta_barra_reta.gif', 'image/exercises/thumb/rosca_direta_barra_reta.png', 'Tempo 2:0:2', 30, 10, 'Sem embalar com a lombar. Suba controlando e contraia no topo.', 'Barra'),
('rosca_alternada_com_banco_inclinado', 'Rosca Alternada Inclinada', 'Bíceps', 'Cabeça Longa do Bíceps', 'image/exercises/gif/rosca_alternada_com_banco_inclinado.gif', 'image/exercises/thumb/rosca_alternada_com_banco_inclinado.png', 'Tempo 3:0:1', 14, 10, 'Estiramento máximo das fibras ao posicionar o braço atrás do tronco.', 'Halteres'),
('rosca_scott_barra_w', 'Rosca Scott Barra W', 'Bíceps', 'Isolamento de Bíceps', 'image/exercises/gif/rosca_scott_barra_w.gif', 'image/exercises/thumb/rosca_scott_barra_w.png', 'Tempo 2:0:2', 28, 10, 'Apoie o peito firme no banco e não hiperestenda os cotovelos no final.', 'Barra'),
('martelo_em_pe', 'Rosca Martelo em Pé', 'Bíceps', 'Braquial & Antebraço', 'image/exercises/gif/martelo_em_pe.gif', 'image/exercises/thumb/martelo_em_pe.png', 'Tempo 2:0:2', 16, 10, 'Pegada neutra constante para densidade de antebraço e braquial.', 'Halteres'),
('rosca_punho', 'Rosca Punho', 'Bíceps', 'Flexores do Antebraço', 'image/exercises/gif/rosca_punho.gif', 'image/exercises/thumb/rosca_punho.png', 'Tempo 2:1:2', 18, 15, 'Excelente para força de pegada e alívio de epicondilite.', 'Barra'),

-- Pernas
('leg_press_45_graus', 'Leg Press 45°', 'Pernas', 'Quadríceps & Glúteos', 'image/exercises/gif/leg_press_45_graus.gif', 'image/exercises/thumb/leg_press_45_graus.png', 'Tempo 3:0:2', 220, 10, 'Pés na largura dos ombros, não tire a lombar do encosto.', 'Máquina'),
('extensor_de_pernas', 'Cadeira Extensora', 'Pernas', 'Isolamento Quadríceps', 'image/exercises/gif/extensor_de_pernas.gif', 'image/exercises/thumb/extensor_de_pernas.png', 'Tempo 2:1:2', 65, 12, 'Segure 1 segundo no topo com os joelhos estendidos e desça com calma.', 'Máquina'),
('stiff', 'Stiff com Barra', 'Pernas', 'Isquiotibiais & Glúteo', 'image/exercises/gif/stiff.gif', 'image/exercises/thumb/stiff.png', 'Tempo 3:0:1', 60, 10, 'Projete o quadril para trás com coluna reta e joelhos semi-flexionados.', 'Barra'),
('abdutora', 'Cadeira Abdutora', 'Pernas', 'Glúteo Médio & Mínimo', 'image/exercises/gif/abdutora.gif', 'image/exercises/thumb/abdutora.png', 'Tempo 2:1:2', 55, 15, 'Fundamental para estabilização de pelve e marcha.', 'Máquina'),

-- Ombros & Trapézio
('desenvolvimento_maquina', 'Desenvolvimento Máquina', 'Ombros', 'Deltóide Anterior', 'image/exercises/gif/desenvolvimento_maquina.gif', 'image/exercises/thumb/desenvolvimento_maquina.png', 'Tempo 2:0:2', 50, 10, 'Trajetória guiada que protege a cápsula articular do ombro.', 'Máquina'),
('neck-press', 'Desenvolvimento Militar', 'Ombros', 'Deltóides & Core', 'image/exercises/gif/neck-press.gif', 'image/exercises/thumb/neck-press.png', 'Tempo 2:0:2', 45, 8, 'Abdômen e glúteos contraídos para proteger a curvatura lombar.', 'Barra'),
('elevacao_lateral_com_halteres_sentado', 'Elevação Lateral Sentado', 'Ombros', 'Deltóide Lateral', 'image/exercises/gif/elevacao_lateral_com_halteres_sentado.gif', 'image/exercises/thumb/elevacao_lateral_com_halteres_sentado.png', 'Tempo 2:1:2', 12, 12, 'Eleve até a linha dos ombros despejando o peso como se girasse um jarro.', 'Halteres'),
('encolhimento_com_barra', 'Encolhimento com Barra', 'Ombros', 'Trapézio Superior', 'image/exercises/gif/encolhimento_com_barra.gif', 'image/exercises/thumb/encolhimento_com_barra.png', 'Tempo 1:1:2', 80, 12, 'Suba em linha reta sem girar os ombros para não desgastar a articulação.', 'Barra'),
('encolhimento_com_halteres', 'Encolhimento Halteres', 'Ombros', 'Trapézio Isolado', 'image/exercises/gif/encolhimento_com_halteres.gif', 'image/exercises/thumb/encolhimento_com_halteres.png', 'Tempo 1:1:2', 28, 12, 'Pegada neutra nas laterais com pico de contração de 1 segundo no topo.', 'Halteres')
ON CONFLICT (slug) DO UPDATE SET
  name = EXCLUDED.name,
  muscle_group = EXCLUDED.muscle_group,
  primary_muscle = EXCLUDED.primary_muscle,
  gif_url = EXCLUDED.gif_url,
  thumb_url = EXCLUDED.thumb_url,
  default_cadence = EXCLUDED.default_cadence,
  default_weight_kg = EXCLUDED.default_weight_kg,
  default_reps = EXCLUDED.default_reps,
  biomechanical_tips = EXCLUDED.biomechanical_tips,
  equipment = EXCLUDED.equipment;
