-- 1) Liste o nome, salário, e-mail e número do departamento dos professores
-- que trabalham no departamento chamado Departamento de
-- Computação.
SELECT
	nome,
	salario,
	email,
	id_departamento
FROM professor
WHERE id_departamento = 
	(SELECT id FROM departamento WHERE nome = 'Departamento de Computação');

-- 2) Liste o id, sigla, nome e número de créditos das disciplinas que possuem
-- número de créditos maior do que as disciplinas de nome Física I e
-- Geometria Analítica.
SELECT
	id,
	sigla,
	nome,
	creditos
FROM disciplina
WHERE creditos > ALL 
	(SELECT creditos FROM disciplina WHERE nome in ('Física I', 'Geometria Analítica'));

-- 3) Liste o id, nome e data de nascimento dos alunos mais velhos que a Júlia
-- Souza ou que o Vinícius Lima.
SELECT
	id,
	nome,
	data_nascimento
FROM aluno
WHERE data_nascimento < ANY
	(SELECT data_nascimento FROM aluno WHERE nome in ('Júlia Souza', 'Vinícius Lima'));

-- 4) Liste o RA, nome, e-mail, id do curso e situação dos alunos que cursam os
-- cursos chamados Ciência da Computação ou Licenciatura em Física.
-- Ordene os resultados por curso.
SELECT
	ra,
	nome,
	email,
	id_curso,
	situacao
FROM aluno
WHERE id_curso IN
	(SELECT id FROM curso WHERE nome in ('Ciência da Computação', 'Licenciatura em Física'))
ORDER BY id_curso;

-- 5) Liste o id, nome e e-mail dos professores que não são responsáveis pelos
-- departamentos chamados Departamento de Matemática ou
-- Departamento de Física.
SELECT
	id,
	nome,
	email
FROM professor
WHERE id NOT IN 
	(SELECT id_prof_responsavel FROM departamento 
		WHERE id_prof_responsavel IS NOT NULL
			  AND nome IN ('Departamento de Matemática', 'Departamento de Física'));

-- 6) Liste o nome e e-mail dos professores que possuem dependentes.
SELECT
	p.nome,
	p.email
FROM professor p
WHERE EXISTS (SELECT 1 FROM dependente d WHERE p.id = d.id_professor);

-- 7) Liste o nome, RA e id do curso dos alunos que não cursam o curso
-- chamado Ciência da Computação. Ordene os resultados por curso.
SELECT
	a.nome,
	a.ra,
	a.id_curso
FROM aluno a
WHERE NOT EXISTS
	(SELECT 1 FROM curso c WHERE c.nome = 'Ciência da Computação' AND a.id_curso = c.id)
ORDER BY a.id_curso;

-- 8) Usando apenas subconsulta, liste o nome e a data de nascimento dos
-- alunos que nasceram na mesma data.
SELECT
	a.nome,
	a.data_nascimento
FROM aluno a
WHERE EXISTS
	(SELECT 1 FROM aluno b WHERE a.id <> b.id AND a.data_nascimento = b.data_nascimento);

-- 9) Liste o id da turma, o id do aluno e a média dos alunos matriculados na
-- disciplina de sigla ESDD.
SELECT
	id_turma,
	id_aluno,
	media
FROM matriculado
WHERE id_turma IN 
	(SELECT id FROM turma
		WHERE id_disciplina = 
			(SELECT id FROM disciplina WHERE sigla = 'ESDD'));
	
-- 10) Liste o id da turma, a média de notas e a média de frequência das turmas
-- cujas disciplinas oferecidas sejam Banco de Dados I ou Cálculo I.
SELECT
	id_turma,
	ROUND(AVG(media), 2) AS media_notas,
	ROUND(AVG(frequencia), 2) AS media_frequencias
FROM matriculado
WHERE id_turma IN
	(SELECT id FROM turma 
		WHERE id_disciplina IN
			(SELECT id FROM disciplina WHERE nome IN ('Banco de Dados I', 'Cálculo I')))
GROUP BY id_turma;

-- 11) Liste o id do curso e a data de nascimento mais recente e a mais antiga
-- dentre os alunos que cursam o curso chamado Licenciatura em
-- Matemática.
SELECT
	id_curso,
	MAX(data_nascimento) AS mais_jovem,
	MIN(data_nascimento) AS mais_velho
FROM aluno
WHERE id_curso = 
	(SELECT id FROM curso WHERE nome = 'Licenciatura em Matemática')
GROUP BY id_curso;

-- 12) Usando operadores de conjuntos, liste o nome, RA e id do curso dos
-- alunos que cursam o curso 1 e ingressaram em 2022, dos que cursam o
-- curso 2 e ingressam em 2021 e dos que cursam o curso 3 e ingressaram
-- em 2023. Ordene os resultados por id do curso e, em seguida, por nome
-- dos alunos.
SELECT
	nome,
	ra,
	id_curso
FROM aluno
WHERE id_curso = 1 AND ano_ingresso = 2022
UNION
SELECT
	nome,
	ra,
	id_curso
FROM aluno
WHERE id_curso = 2 AND ano_ingresso = 2021
UNION
SELECT
	nome,
	ra,
	id_curso
FROM aluno
WHERE id_curso = 3 AND ano_ingresso = 2023
ORDER BY id_curso, nome;

13) Liste a sigla, nome e número de créditos das disciplinas que possuem
pré-requisitos e que foram ministradas em alguma turma. Utilize
operadores de conjuntos para auxiliar na listagem.
SELECT
	sigla,
	nome,
	creditos
FROM disciplina
WHERE id IN
	(SELECT id_disciplina FROM disciplina_prerequisito
	 INTERSECT
	 SELECT id_disciplina FROM turma);

-- 14) (Desafio) Liste o id da disciplina, o id da turma que a ofereceu e a
-- quantidade de alunos que cursaram a disciplina na turma para as
-- disciplinas que não possuem pré-requisitos. Deixe nos resultados
-- somente aquelas disciplinas cujas turmas tiveram menos do que 10
-- alunos. Ordene os resultados por id de disciplina. Utilize operadores de
-- conjuntos para auxiliar na solução.
SELECT
	t.id_disciplina AS id_disciplina,
	t.id AS id_turma,
	COUNT(*) AS qtde_alunos
FROM matriculado m
JOIN turma t
	ON m.id_turma = t.id
WHERE t.id_disciplina IN
	(SELECT id FROM disciplina
	 EXCEPT
	 SELECT id_disciplina FROM disciplina_prerequisito)
GROUP BY t.id_disciplina, t.id
HAVING COUNT(*) < 10
ORDER BY id_disciplina;