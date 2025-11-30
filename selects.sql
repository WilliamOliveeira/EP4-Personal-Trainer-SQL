-- selects.sql
-- Example SELECT queries (JOIN, WHERE, ORDER BY, LIMIT)

-- 1. Listar próximos agendamentos confirmados com dados do aluno e personal trainer
SELECT a.AgendamentoID, al.Nome AS Aluno, pt.Nome AS Personal, a.DataHora, a.Status
FROM Agendamento a
JOIN Aluno al ON al.AlunoID = a.AlunoID
JOIN PersonalTrainer pt ON pt.PTID = a.PTID
WHERE a.DataHora >= NOW()
ORDER BY a.DataHora
LIMIT 10;

-- 2. Consultar histórico de treinos de um aluno específico (por CPF)
SELECT t.TreinoID, t.DataHora, t.Duracao, t.Observacoes, p.NomePlano
FROM Treino t
LEFT JOIN Agendamento ag ON ag.AgendamentoID = t.AgendamentoID
LEFT JOIN PlanoTreino p ON p.PlanoID = t.PlanoID
LEFT JOIN Aluno al ON al.AlunoID = ag.AlunoID
WHERE al.CPF = '123.456.789-00'
ORDER BY t.DataHora DESC;

-- 3. Quantidade de treinos por personal trainer no mês atual
SELECT pt.PTID, pt.Nome, COUNT(t.TreinoID) AS TotalTreinos
FROM PersonalTrainer pt
LEFT JOIN Agendamento a ON a.PTID = pt.PTID
LEFT JOIN Treino t ON t.AgendamentoID = a.AgendamentoID AND DATE_TRUNC('month', t.DataHora) = DATE_TRUNC('month', NOW())
GROUP BY pt.PTID, pt.Nome
ORDER BY TotalTreinos DESC;

-- 4. Listar exercícios cadastrados que atuam em 'Peito'
SELECT * FROM Exercicio WHERE MusculoAlvo ILIKE '%Peito%';

-- 5. Buscar alunos com planos ativos (DataFim >= today)
SELECT al.AlunoID, al.Nome, p.NomePlano, p.DataInicio, p.DataFim
FROM Aluno al
JOIN PlanoTreino p ON p.AlunoID = al.AlunoID
WHERE p.DataFim >= CURRENT_DATE
ORDER BY p.DataFim ASC;
