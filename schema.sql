-- schema.sql
-- DDL for Personal Trainer database (PostgreSQL)

CREATE TABLE IF NOT EXISTS Aluno (
  AlunoID SERIAL PRIMARY KEY,
  Nome VARCHAR(100) NOT NULL,
  CPF VARCHAR(14) UNIQUE,
  Telefone VARCHAR(20),
  Email VARCHAR(100),
  DataNascimento DATE
);

CREATE TABLE IF NOT EXISTS PersonalTrainer (
  PTID SERIAL PRIMARY KEY,
  Nome VARCHAR(100) NOT NULL,
  CPF VARCHAR(14) UNIQUE,
  Telefone VARCHAR(20),
  Especialidade VARCHAR(80)
);

CREATE TABLE IF NOT EXISTS PlanoTreino (
  PlanoID SERIAL PRIMARY KEY,
  AlunoID INT NOT NULL REFERENCES Aluno(AlunoID) ON DELETE CASCADE,
  NomePlano VARCHAR(100),
  DataInicio DATE,
  DataFim DATE,
  Objetivos TEXT
);

CREATE TABLE IF NOT EXISTS Agendamento (
  AgendamentoID SERIAL PRIMARY KEY,
  AlunoID INT NOT NULL REFERENCES Aluno(AlunoID) ON DELETE CASCADE,
  PTID INT NOT NULL REFERENCES PersonalTrainer(PTID) ON DELETE RESTRICT,
  DataHora TIMESTAMP NOT NULL,
  Status VARCHAR(20) DEFAULT 'Agendado',
  Observacoes TEXT,
  UNIQUE (AlunoID, PTID, DataHora)
);

CREATE TABLE IF NOT EXISTS Treino (
  TreinoID SERIAL PRIMARY KEY,
  AgendamentoID INT REFERENCES Agendamento(AgendamentoID) ON DELETE SET NULL,
  PlanoID INT REFERENCES PlanoTreino(PlanoID) ON DELETE SET NULL,
  DataHora TIMESTAMP,
  Duracao INT, -- minutos
  Observacoes TEXT
);

CREATE TABLE IF NOT EXISTS Exercicio (
  ExercicioID SERIAL PRIMARY KEY,
  Nome VARCHAR(100),
  MusculoAlvo VARCHAR(80),
  Descricao TEXT
);

CREATE TABLE IF NOT EXISTS TreinoExercicio (
  TreinoID INT REFERENCES Treino(TreinoID) ON DELETE CASCADE,
  ExercicioID INT REFERENCES Exercicio(ExercicioID) ON DELETE CASCADE,
  Series INT,
  Repeticoes INT,
  Carga NUMERIC(6,2),
  PRIMARY KEY (TreinoID, ExercicioID)
);

CREATE TABLE IF NOT EXISTS Notificacao (
  NotificacaoID SERIAL PRIMARY KEY,
  AlunoID INT REFERENCES Aluno(AlunoID) ON DELETE CASCADE,
  AgendamentoID INT REFERENCES Agendamento(AgendamentoID) ON DELETE CASCADE,
  Tipo VARCHAR(50),
  Mensagem TEXT,
  DataEnvio TIMESTAMP,
  Lido BOOLEAN DEFAULT FALSE
);
