SELECT Aluno.nome AS aluno, Turma.nome_turma
FROM Matricula

JOIN Aluno ON Matricula.id_aluno = Aluno.id_aluno
JOIN Turma ON Matricula.id_turma = Turma.id_turma;