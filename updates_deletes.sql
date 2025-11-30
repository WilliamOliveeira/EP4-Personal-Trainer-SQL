-- updates_deletes.sql
-- Example UPDATE and DELETE commands with conditions

-- UPDATE examples (3)
-- 1. Atualizar status do agendamento para 'Realizado' após treino
UPDATE Agendamento SET Status = 'Realizado' WHERE AgendamentoID = 1;

-- 2. Ajustar duração de um treino identificado
UPDATE Treino SET Duracao = 70 WHERE TreinoID = 1;

-- 3. Corrigir telefone de um aluno
UPDATE Aluno SET Telefone = '+55 61 99999-0009' WHERE AlunoID = 3;

-- DELETE examples (3)
-- 1. Deletar notificações lidas há mais de 30 dias
DELETE FROM Notificacao WHERE Lido = TRUE AND DataEnvio < NOW() - INTERVAL '30 days';

-- 2. Remover agendamentos cancelados de uma data passada
DELETE FROM Agendamento WHERE Status = 'Cancelado' AND DataHora < NOW() - INTERVAL '7 days';

-- 3. Excluir plano antigo sem treinos associados (exemplo condicional)
DELETE FROM PlanoTreino p
WHERE NOT EXISTS (
  SELECT 1 FROM Treino t WHERE t.PlanoID = p.PlanoID
) AND p.DataFim < NOW() - INTERVAL '365 days';
