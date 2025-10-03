--Comando para usar um banco de dados
USE db_escola_M;

--Comando para inserir um novo registro
INSERT INTO tb_escola(nome, endereco)
VALUES('Moura Branco', 'Rua Tapajós, 1085 - Olímpico');

SELECT * FROM tb_escola;

--REGISTRO NA TABELA ALUNO
INSERT INTO tb_aluno(nome, cpf, data_nasc, matricula, ID_Escola)
VALUES
('Ronaldo', '46206715094', '2009/01/30', 'YbN72xJBe5', 1),
('Valdemir', '25996411016', '2002/05/29', 'Ocug9jMDwh', 1),

INSERT INTO tb_aluno(nome, cpf, data_nasc, matricula, ID_Escola)
VALUES
('Robinho', '02868983065', '2000/12/25', 'rhZNPZtOQh', 1),
('Oswaldinho', '89933541030', '2000/12/25', 'iI8aWQiitJ', 1),
('Raimunda', '61368845002', '2000/12/25', '6Zso6wqaNy', 1);

SELECT * FROM tb_aluno;

--REGISTRO NA TABELA TURMA
INSERT INTO tb_turma(numero_sal, periodo, serie, nome_turma, ID_Escola)
VALUES
(7, 'manha', '2', 'Os mais mais', 1),
(6, 'tarde', '1', 'Os recalcados', 1);

SELECT * FROM tb_turma;

--REGISTRO NA TABELA PROVA
INSERT INTO tb_prova(professor, materia, duracao, nota, data_prova, ID_Aluno)
VALUES
('Edson', 'Matematica', '1:30:00', 7.5, '2025/05/14', 1),
('Rafaela', 'Portugues', '1:30:00', 9.0, '2025/08/23', 1);

SELECT * FROM tb_prova;

--TABELA TURMAPROVA - INTERMEDIÁRIA

INSERT INTO tb_turma_prova(ID_Turma, ID_Prova)
VALUES 
(1, 6),
(1, 5);

SELECT * FROM tb_turma_prova;

--COMANDO QUE ATUALIZA O NOME DE UM ALUNO PELO SEU ID
UPDATE tb_aluno
SET nome = 'Gustavo'
WHERE cpf = '61368845002';

--COMANDO QUE EXCLUI UM REGISTRO
DELETE FROM tb_aluno
WHERE id = '9';

DELETE FROM tb_aluno
WHERE id = '10';

DELETE FROM tb_aluno
WHERE id = '11';

DELETE FROM tb_aluno
WHERE id = '12';

DELETE FROM tb_aluno
WHERE id = '13';

SELECT * FROM tb_aluno;

DELETE FROM tb_turma
WHERE id = '1';

DELETE FROM tb_turma
WHERE id = '2';

DELETE FROM tb_turma
WHERE id = '3';

DELETE FROM tb_turma
WHERE id = '4';

DELETE FROM tb_turma
WHERE id = '5';

DELETE FROM tb_turma
WHERE id = '6';

DELETE FROM tb_turma
WHERE id = '7';

DELETE FROM tb_turma
WHERE id = '8';

SELECT * FROM tb_turma;

