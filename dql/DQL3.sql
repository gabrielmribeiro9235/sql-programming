-- 1) Liste o id, nome e descrição dos cursos, bem como o id e nome dos
-- departamentos a que pertencem.
SELECT 
	c.id AS id_curso,
	c.nome AS nome_curso,
	c.descricao AS descricao_curso,
	d.id AS id_departamento,
	d.nome AS nome_departamento
FROM curso c
JOIN departamento d
	ON c.id_departamento = d.id;

-- 2) Liste o id e nome dos departamentos, bem como a sigla, nome e número de
-- créditos das disciplinas que oferecem. Considere apenas o Departamento
-- de Computação e o Departamento de Matemática na listagem. Ordene os
-- resultados por nome de departamento e, em seguida, por sigla do curso.
SELECT
	dep.id AS id_departamento,
	dep.nome AS nome_departamento,
	dis.sigla AS sigla_disciplina,
	dis.nome AS nome_disciplina,
	dis.creditos AS credito_disciplina
FROM departamento dep
JOIN disciplina dis
	ON dep.id = dis.id_departamento
WHERE dep.nome in ('Departamento de Computação', 'Departamento de Matemática')
ORDER BY nome_departamento, sigla_disciplina;

-- 3) Liste o nome dos professores e o nome, data de nascimento e grau de
-- parentesco de seus dependentes. Ordene os resultados por nome de
-- professor e, em seguida, por data de nascimento do dependente
-- decrescentemente.
SELECT
	p.nome AS nome_professor,
	d.nome AS nome_dependente,
	d.data_nascimento AS data_nascimento_dependente,
	d.grau_parentesco AS grau_parentesco_dependente
FROM professor p
JOIN dependente d
	ON p.id = d.id_professor
ORDER BY nome_professor, data_nascimento_dependente DESC;

-- 4) Liste o nome dos professores e o nome, data de nascimento e grau de
-- parentesco de seus dependentes. Ordene os resultados por nome de
-- professor e, em seguida, por nome do dependente. Inclua na listagem todos
-- os professores, mesmo os que não possuem dependentes.
SELECT
	p.nome AS nome_professor,
	d.nome AS nome_dependente,
	d.data_nascimento AS data_nascimento_dependente,
	d.grau_parentesco AS grau_parentesco_dependente
FROM professor p
LEFT JOIN dependente d
	ON p.id = d.id_professor
ORDER BY nome_professor, nome_dependente;

-- 5) Liste o id, ano e semestre das turmas, bem como o nome do professor que a
-- ministrou, além da sigla e do nome da disciplina oferecida na turma.
SELECT
	t.id AS id_turma,
	t.ano AS ano_turma,
	t.semestre AS semestre_turma,
	p.nome AS nome_professor,
	d.sigla AS sigla_disciplina,
	d.nome AS nome_disciplina
FROM turma t
JOIN professor p
	ON t.id_professor = p.id
JOIN disciplina d
	ON t.id_disciplina = d.id;

-- 6) Liste o id, a sigla e o nome das disciplinas, além da sigla e nome das
-- disciplinas que são seus pré-requisitos. Ordene os resultados por nome da
-- disciplina e, em seguida, por nome da disciplina que é pré-requisito.
SELECT
	a.id AS id_disciplina,
	a.sigla AS sigla_disciplina,
	a.nome AS nome_disciplina,
	b.sigla AS sigla_pre_req,
	b.nome AS nome_pre_req
FROM disciplina a
JOIN disciplina_prerequisito dp
	ON dp.id_disciplina = a.id
JOIN disciplina b
	ON dp.id_prerequisito = b.id
ORDER BY nome_disciplina, nome_pre_req;

-- 7) Liste a sigla e nome da disciplina Banco de Dados I, o RA, nome e situação
-- dos alunos que a cursaram, bem como o id da turma, ano e semestre em que
-- cursaram a disciplina, além de suas médias e frequências. Ordene os
-- resultados por média obtida, de forma decrescente.
SELECT
	d.sigla AS sigla_disciplina,
	d.nome AS nome_disciplina,
	a.ra AS ra_aluno,
	a.nome AS nome_aluno,
	a.situacao AS situacao_aluno,
	t.id AS id_turma,
	t.ano AS ano_turma,
	t.semestre AS semestre_turma,
	m.media AS media_matriculado,
	m.frequencia AS frequencia_matriculado
FROM disciplina d
JOIN turma t
	ON d.id = t.id_disciplina
JOIN matriculado m
	ON t.id = m.id_turma
JOIN aluno a
	ON m.id_aluno = a.id
WHERE d.nome = 'Banco de Dados I'
ORDER BY media_matriculado DESC;

-- 8) Para as disciplinas pertencentes ao curso Licenciatura em Matemática, liste a
-- sigla e o nome da disciplina, o nome do departamento a que pertence a
-- disciplina, o id, ano e semestre das turmas oferecidas, o nome do professor
-- que a ministrou, o RA e nome dos alunos que as cursaram, além da média e
-- frequência obtidas por eles. Deixe na listagem somente os alunos que
-- obtiveram média >= 6,0 e frequência >= 75,0. Ordene os resultados por
-- sigla da disciplina e, em seguida, por nome do aluno.
SELECT
	dis.sigla AS sigla_disciplina,
	dis.nome AS nome_disciplina,
	dep.nome AS nome_departamento,
	t.id AS id_turma,
	t.ano AS ano_turma,
	t.semestre AS semestre_turma,
	p.nome AS nome_professor,
	a.ra AS ra_aluno,
	a.nome AS nome_aluno,
	m.media AS media_matriculado,
	m.frequencia AS frequencia_matriculado
FROM disciplina dis
JOIN departamento dep
	ON dis.id_departamento = dep.id
JOIN curso c
	ON dep.id = c.id_departamento
JOIN turma t
	ON dis.id = t.id_disciplina
JOIN professor p
	ON t.id_professor = p.id
JOIN matriculado m
	ON t.id = m.id_turma
JOIN aluno a
	ON m.id_aluno = a.id
WHERE c.nome = 'Licenciatura em Matemática'
	AND m.media >= 6.0
	AND m.frequencia >= 75.0
ORDER BY sigla_disciplina, nome_aluno;

-- 9) Liste o nome do curso e a quantidade de alunos de cada curso.
SELECT
	c.nome AS nome_curso,
	COUNT(*) AS qtde_alunos
FROM curso c
JOIN aluno a
	ON c.id = a.id_curso
GROUP BY nome_curso;

-- 10) Liste o nome do departamento e a soma salarial dos professores de cada
-- departamento. Deixe na listagem somente os departamentos cuja soma
-- salarial ultrapasse 28.600,00.
SELECT
	d.nome AS nome_departamento,
	SUM(p.salario) AS soma_salarial
FROM departamento d
JOIN professor p
	ON d.id = p.id_departamento
GROUP BY nome_departamento
HAVING SUM(p.salario) > 28600.00;

-- 11) DESAFIO: Liste o nome e a data de nascimento dos alunos que nasceram na
-- mesma data.
SELECT
	a.nome,
	a.data_nascimento,
	b.nome,
	b.data_nascimento
FROM aluno a
JOIN aluno b
	ON a.data_nascimento = b.data_nascimento AND a.nome != b.nome;