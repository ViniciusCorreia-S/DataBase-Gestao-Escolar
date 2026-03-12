USE gestao_escolar;

CREATE TABLE pessoas ( 
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(255) NOT NULL,
    idade INT NOT NULL,
    cpf VARCHAR(14) UNIQUE
);

CREATE TABLE alunos (
    id INT PRIMARY KEY,
    turma VARCHAR(255) NOT NULL,
    FOREIGN KEY (id) REFERENCES pessoas(id)
    ON DELETE CASCADE
);

CREATE TABLE notas (
	id INT PRIMARY KEY,
	nota1 DECIMAL(5,2),
	nota2 DECIMAL(5,2),
	nota3 DECIMAL(5,2),
	FOREIGN KEY (id) REFERENCES alunos(id)
);

CREATE TABLE professores (
    id INT PRIMARY KEY,
    disciplina VARCHAR(255),
    FOREIGN KEY (id) REFERENCES pessoas(id)
    ON DELETE CASCADE
);

CREATE TABLE salarios (
	id INT PRIMARY KEY,
	salario DECIMAL(10, 2),
	FOREIGN KEY (id) REFERENCES pessoas(id)
);

CREATE TABLE turmas (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(255) UNIQUE NOT NULL
);

CREATE TABLE alunos_turmas (
    id INT AUTO_INCREMENT PRIMARY KEY,
    aluno_id INT NOT NULL,
    turma_id INT NOT NULL,

    FOREIGN KEY (aluno_id) REFERENCES alunos(id)
    ON DELETE CASCADE,

    FOREIGN KEY (turma_id) REFERENCES turmas(id)
    ON DELETE CASCADE
);