--COMANDO QUE CRIA UM NOVO BANCO DE DADOS NO SSMS
CREATE DATABASE db_escola_M;

--Comando que separa em blocos, executando em ordem sequencial
GO

--Comando que usa um db criado
USE db_escola_M;

--Comando que cria tabela
CREATE TABLE tb_escola(
	ID_Escola	INT				IDENTITY(1,1)	PRIMARY KEY
	,nome		NVARCHAR(255)					NOT NULL
	,endereco	NVARCHAR(255)					NOT NULL
);
GO

--Comando para consultar tabelas
SELECT * FROM tb_escola;

--TABELA ALUNO
CREATE TABLE tb_aluno(
	id			INT				IDENTITY(1,1)	PRIMARY KEY
	,nome		NVARCHAR(255)					NOT NULL
	,cpf		NCHAR	(11)	UNIQUE			NOT NULL
	,matricula	NVARCHAR(10)	UNIQUE			NOT NULL
	,data_nasc	DATE							NOT NULL
	,ID_Escola	INT								NOT NULL

	,FOREIGN KEY (ID_Escola) REFERENCES tb_escola(id)

);

--Comando para consultar tabelas
SELECT * FROM tb_aluno;

--TABELA PROVA
CREATE TABLE tb_prova(
	id			INT				IDENTITY(1,1)	PRIMARY KEY
	,professor	NVARCHAR(255)					NOT NULL
	,materia	NVARCHAR(100)					NOT NULL
	,duracao	TIME							NOT NULL
	,nota		DECIMAL(2,1)					NOT NULL
	,data_prova	DATE							NOT NULL
	,ID_Aluno	INT								NOT NULL

	FOREIGN KEY (ID_Aluno) REFERENCES tb_aluno(id)
);

SELECT * FROM tb_prova;

--TABELA TURMA
CREATE TABLE tb_turma(
	id			INT				IDENTITY(1,1)	PRIMARY KEY
	,numero_sal INT								NOT NULL
	,periodo	NCHAR(5)						NOT NULL
	,serie		INT								NOT NULL
	,nome_turma NVARCHAR(100)					NOT NULL
	,ID_Escola	INT								NOT NULL

	FOREIGN KEY (ID_Escola) REFERENCES tb_escola(id)
);

SELECT * FROM tb_turma;

--TABELA TURMAPROVA
CREATE TABLE tb_turma_prova(
	ID_Turma	INT	NOT NULL,
	ID_Prova	INT NOT NULL,

	PRIMARY KEY(ID_Turma, ID_Prova)
);

SELECT * FROM tb_turma_prova;