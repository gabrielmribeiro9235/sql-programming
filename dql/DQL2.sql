-- 1. Liste a quantidade de professores que nasceram antes de 01/01/1980.
SELECT COUNT(data_nascimento) FROM professor
	WHERE data_nascimento < '01/01/1980';

-- 2. Liste a quantidade de alunos de cada sexo.
SELECT COUNT(*) FROM aluno 
	WHERE sexo IS NOT NULL
	GROUP BY sexo;

-- 3. Liste o id da turma, a maior e a menor média de notas para cada
-- turma. Ordene os resultados por id de turma.
SELECT id_turma, MAX(media), MIN(media) FROM matriculado
	GROUP BY id_turma
	ORDER BY id_turma;

-- 4. Liste o ano de ingresso, o sexo, além da maior e da menor data de
-- nascimento dos alunos de cada sexo por ano de ingresso. Ordene os
-- resultados por ano de ingresso e, em seguida, por sexo.
SELECT 
	ano_ingresso,
	sexo,
	MAX(data_nascimento),
	MIN(data_nascimento)
FROM aluno
WHERE sexo IS NOT NULL
GROUP BY ano_ingresso, sexo
ORDER BY ano_ingresso, sexo;

-- 5. Liste o id do departamento e a soma salarial dos professores dos
-- departamentos 1 ou 2. Ordene os resultados por ordem decrescente
-- de folha salarial de departamento.
SELECT id_departamento, SUM(salario) FROM professor
	WHERE id_departamento IN (1, 2)
	GROUP BY id_departamento
	ORDER BY SUM(salario) DESC;

-- 6. Liste a média de frequência de cada turma considerando apenas as
-- turmas que possuem uma média de frequência maior ou igual a 80.0.
-- Ordene os resultados por média de frequência decrescentemente.
SELECT AVG(frequencia) FROM matriculado
	GROUP BY id_turma
	HAVING AVG(frequencia) >= 80.0
	ORDER BY AVG(frequencia) DESC;

-- 7. Lista o id do curso e a quantidade de alunos em situação Cursando de
-- cada curso. Considere apenas os cursos com menos de 15 alunos.
SELECT id_curso, COUNT(*) FROM aluno
	WHERE situacao = 'Cursando'
	GROUP BY id_curso
	HAVING COUNT(*) < 15;

-- 8. Liste o id do professor e a média de idade de seus dependentes.
-- Deixe na listagem apenas os professores cuja média de idade de seus
-- dependentes seja maior que 18. Ordene os resultados por média de
-- idade. 
SELECT id_professor, AVG(EXTRACT(YEAR FROM AGE(data_nascimento))) FROM dependente
	GROUP BY id_professor
	HAVING AVG(EXTRACT(YEAR FROM AGE(data_nascimento))) > 18
	ORDER BY AVG(EXTRACT(YEAR FROM AGE(data_nascimento)));