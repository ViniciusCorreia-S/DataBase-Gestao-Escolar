INSERT INTO Aluno (nome, idade, cpf)
VALUES
('João Silva', 16, '123.456.789-00'),
('Maria Souza', 15, '987.654.321-00');

INSERT INTO Professor (nome, idade, cpf)
VALUES
('Carlos Mendes', 40, '111.222.333-44'),
('Ana Lima', 35, '555.666.777-88');

INSERT INTO Turma (nome_turma, id_professor)
VALUES
('A', 1),
('B', 2);

INSERT INTO Matricula (id_aluno, id_turma, data_matricula)
VALUES
(1,1,'2026-03-01'),
(2,1,'2026-03-01');