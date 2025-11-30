-- inserts.sql
-- Sample INSERT statements to populate main tables

-- Alunos
INSERT INTO Aluno (Nome, CPF, Telefone, Email, DataNascimento) VALUES
('Lucas Silva', '123.456.789-00', '+55 61 99999-0001', 'lucas.silva@example.com', '1990-04-15'),
('Mariana Costa', '987.654.321-00', '+55 61 99999-0002', 'mariana.costa@example.com', '1988-08-20'),
('Pedro Almeida', '111.222.333-44', '+55 61 99999-0003', 'pedro.almeida@example.com', '1995-12-05');

-- Personal Trainers
INSERT INTO PersonalTrainer (Nome, CPF, Telefone, Especialidade) VALUES
('Rafael Gomes', '555.666.777-88', '+55 61 98888-0001', 'Musculação'),
('Ana Paula', '444.333.222-11', '+55 61 98888-0002', 'Emagrecimento');

-- Planos de Treino
INSERT INTO PlanoTreino (AlunoID, NomePlano, DataInicio, DataFim, Objetivos) VALUES
(1, 'Plano Hipertrofia 12 semanas', '2025-10-01', '2026-01-01', 'Aumentar massa muscular'),
(2, 'Plano Condicionamento 8 semanas', '2025-11-01', '2025-12-27', 'Melhorar resistência');

-- Agendamentos
INSERT INTO Agendamento (AlunoID, PTID, DataHora, Status, Observacoes) VALUES
(1, 1, '2025-11-30 18:00:00', 'Confirmado', 'Treino superior'),
(2, 2, '2025-12-01 07:30:00', 'Agendado', 'Avaliação inicial'),
(3, 1, '2025-12-02 19:00:00', 'Agendado', NULL);

-- Treinos (gerados após realização)
INSERT INTO Treino (AgendamentoID, PlanoID, DataHora, Duracao, Observacoes) VALUES
(1, 1, '2025-11-30 18:00:00', 60, 'Boa execução, aumentar carga no supino'),
(NULL, 2, '2025-12-01 07:30:00', 45, 'Avaliação realizada');

-- Exercícios
INSERT INTO Exercicio (Nome, MusculoAlvo, Descricao) VALUES
('Supino Reto', 'Peito', 'Supino com barra'),
('Agachamento', 'Pernas', 'Agachamento livre'),
('Remada Curvada', 'Costas', 'Remada com barra');

-- TreinoExercicio
-- linking exercises to treino 1 (if treino id exists)
INSERT INTO TreinoExercicio (TreinoID, ExercicioID, Series, Repeticoes, Carga) VALUES
(1, 1, 4, 8, 40.00),
(1, 3, 4, 10, 60.00),
(2, 2, 3, 12, 50.00);

-- Notificações
INSERT INTO Notificacao (AlunoID, AgendamentoID, Tipo, Mensagem, DataEnvio) VALUES
(1, 1, 'Lembrete', 'Lembrete: Treino hoje às 18:00', '2025-11-30 09:00:00'),
(2, 2, 'Lembrete', 'Lembrete: Avaliação amanhã às 07:30', '2025-11-30 10:00:00');
