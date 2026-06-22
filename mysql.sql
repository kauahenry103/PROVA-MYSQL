SHOW DATABASES;
USE academia_movimento;

SHOW TABLES;

DESCRIBE alunos;

SELECT COUNT(*) AS total_pagamentos
FROM pagamentos;

SELECT *
FROM planos
ORDER BY valor_mensal DESC;

CREATE TABLE equipamentos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(60) NOT NULL,
    marca VARCHAR(40),
    data_compra DATE,
    em_uso BOOLEAN DEFAULT TRUE
);

-- ALTER TABLE alunos ADD telefone VARCHAR(15);

DROP TABLE IF EXISTS equipamentos;

INSERT INTO alunos (
    nome,
    email,
    data_matricula,
    data_nascimento,
    plano_id,
    ativo
)
VALUES (
    'Mariana Rocha',
    'mariana.r@email.com',
    CURDATE(),
    '1995-06-15',
    2,
    TRUE
);

UPDATE instrutores
SET salario = salario * 1.08
WHERE salario < 3700;

START TRANSACTION;

UPDATE inscricoes
SET status = 'cancelada'
WHERE aluno_id = 4
  AND status = 'ativa';

SELECT *
FROM inscricoes
WHERE aluno_id = 4;

COMMIT;

SELECT nome, email, data_matricula
FROM alunos
WHERE ativo = TRUE
ORDER BY data_matricula DESC;

SELECT nome, salario
FROM instrutores
WHERE especialidade <> 'Yoga'
ORDER BY salario ASC;

SELECT nome, valor_mensal
FROM planos
WHERE valor_mensal BETWEEN 100 AND 200;

SELECT nome
FROM alunos
WHERE nome LIKE 'A%'
   OR nome LIKE '%Souza%';

SELECT a.nome AS aluno,
       p.nome AS plano
FROM alunos a
LEFT JOIN planos p
ON a.plano_id = p.id;

SELECT a.nome AS aula,
       i.nome AS instrutor
FROM aulas a
INNER JOIN instrutores i
ON a.instrutor_id = i.id
ORDER BY a.nome;

SELECT al.nome AS aluno,
       au.nome AS aula,
       i.nome AS instrutor
FROM inscricoes ins
INNER JOIN alunos al ON ins.aluno_id = al.id
INNER JOIN aulas au ON ins.aula_id = au.id
INNER JOIN instrutores i ON au.instrutor_id = i.id
WHERE ins.status = 'ativa'
ORDER BY al.nome;

SELECT p.nome,
       COUNT(a.id) AS quantidade_alunos
FROM planos p
INNER JOIN alunos a ON p.id = a.plano_id
GROUP BY p.id, p.nome
HAVING COUNT(a.id) >= 1;

SELECT especialidade,
       ROUND(AVG(salario), 2) AS media_salarial
FROM instrutores
GROUP BY especialidade;

SELECT a.nome,
       COUNT(*) AS quantidade_inscricoes
FROM aulas a
INNER JOIN inscricoes i ON a.id = i.aula_id
WHERE i.status = 'ativa'
GROUP BY a.id, a.nome
HAVING COUNT(*) > 2;

SELECT nome
FROM alunos
WHERE plano_id IN (
    SELECT id
    FROM planos
    WHERE valor_mensal >
          (SELECT AVG(valor_mensal) FROM planos)
);SHOW DATABASES;
USE academia_movimento;

SHOW TABLES;

DESCRIBE alunos;

SELECT COUNT(*) AS total_pagamentos
FROM pagamentos;

SELECT *
FROM planos
ORDER BY valor_mensal DESC;

CREATE TABLE equipamentos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(60) NOT NULL,
    marca VARCHAR(40),
    data_compra DATE,
    em_uso BOOLEAN DEFAULT TRUE
);

-- ALTER TABLE alunos ADD telefone VARCHAR(15);

DROP TABLE IF EXISTS equipamentos;

INSERT INTO alunos (
    nome,
    email,
    data_matricula,
    data_nascimento,
    plano_id,
    ativo
)
VALUES (
    'Mariana Rocha',
    'mariana.r@email.com',
    CURDATE(),
    '1995-06-15',
    2,
    TRUE
);

UPDATE instrutores
SET salario = salario * 1.08
WHERE salario < 3700;

START TRANSACTION;

UPDATE inscricoes
SET status = 'cancelada'
WHERE aluno_id = 4
  AND status = 'ativa';

SELECT *
FROM inscricoes
WHERE aluno_id = 4;

COMMIT;

SELECT nome, email, data_matricula
FROM alunos
WHERE ativo = TRUE
ORDER BY data_matricula DESC;

SELECT nome, salario
FROM instrutores
WHERE especialidade <> 'Yoga'
ORDER BY salario ASC;

SELECT nome, valor_mensal
FROM planos
WHERE valor_mensal BETWEEN 100 AND 200;

SELECT nome
FROM alunos
WHERE nome LIKE 'A%'
   OR nome LIKE '%Souza%';

SELECT a.nome AS aluno,
       p.nome AS plano
FROM alunos a
LEFT JOIN planos p
ON a.plano_id = p.id;

SELECT a.nome AS aula,
       i.nome AS instrutor
FROM aulas a
INNER JOIN instrutores i
ON a.instrutor_id = i.id
ORDER BY a.nome;

SELECT al.nome AS aluno,
       au.nome AS aula,
       i.nome AS instrutor
FROM inscricoes ins
INNER JOIN alunos al ON ins.aluno_id = al.id
INNER JOIN aulas au ON ins.aula_id = au.id
INNER JOIN instrutores i ON au.instrutor_id = i.id
WHERE ins.status = 'ativa'
ORDER BY al.nome;

SELECT p.nome,
       COUNT(a.id) AS quantidade_alunos
FROM planos p
INNER JOIN alunos a ON p.id = a.plano_id
GROUP BY p.id, p.nome
HAVING COUNT(a.id) >= 1;

SELECT especialidade,
       ROUND(AVG(salario), 2) AS media_salarial
FROM instrutores
GROUP BY especialidade;

SELECT a.nome,
       COUNT(*) AS quantidade_inscricoes
FROM aulas a
INNER JOIN inscricoes i ON a.id = i.aula_id
WHERE i.status = 'ativa'
GROUP BY a.id, a.nome
HAVING COUNT(*) > 2;

SELECT nome
FROM alunos
WHERE plano_id IN (
    SELECT id
    FROM planos
    WHERE valor_mensal >
          (SELECT AVG(valor_mensal) FROM planos)
);

SELECT nome
FROM instrutores
WHERE id NOT IN (
    SELECT DISTINCT instrutor_id
    FROM aulas
    WHERE instrutor_id IS NOT NULL
);SHOW DATABASES;
USE academia_movimento;

SHOW TABLES;

DESCRIBE alunos;

SELECT COUNT(*) AS total_pagamentos
FROM pagamentos;

SELECT *
FROM planos
ORDER BY valor_mensal DESC;

CREATE TABLE equipamentos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(60) NOT NULL,
    marca VARCHAR(40),
    data_compra DATE,
    em_uso BOOLEAN DEFAULT TRUE
);

-- ALTER TABLE alunos ADD telefone VARCHAR(15);

DROP TABLE IF EXISTS equipamentos;

INSERT INTO alunos (
    nome,
    email,
    data_matricula,
    data_nascimento,
    plano_id,
    ativo
)
VALUES (
    'Mariana Rocha',
    'mariana.r@email.com',
    CURDATE(),
    '1995-06-15',
    2,
    TRUE
);

UPDATE instrutores
SET salario = salario * 1.08
WHERE salario < 3700;

START TRANSACTION;

UPDATE inscricoes
SET status = 'cancelada'
WHERE aluno_id = 4
  AND status = 'ativa';

SELECT *
FROM inscricoes
WHERE aluno_id = 4;

COMMIT;

SELECT nome, email, data_matricula
FROM alunos
WHERE ativo = TRUE
ORDER BY data_matricula DESC;

SELECT nome, salario
FROM instrutores
WHERE especialidade <> 'Yoga'
ORDER BY salario ASC;

SELECT nome, valor_mensal
FROM planos
WHERE valor_mensal BETWEEN 100 AND 200;

SELECT nome
FROM alunos
WHERE nome LIKE 'A%'
   OR nome LIKE '%Souza%';

SELECT a.nome AS aluno,
       p.nome AS plano
FROM alunos a
LEFT JOIN planos p
ON a.plano_id = p.id;

SELECT a.nome AS aula,
       i.nome AS instrutor
FROM aulas a
INNER JOIN instrutores i
ON a.instrutor_id = i.id
ORDER BY a.nome;

SELECT al.nome AS aluno,
       au.nome AS aula,
       i.nome AS instrutor
FROM inscricoes ins
INNER JOIN alunos al ON ins.aluno_id = al.id
INNER JOIN aulas au ON ins.aula_id = au.id
INNER JOIN instrutores i ON au.instrutor_id = i.id
WHERE ins.status = 'ativa'
ORDER BY al.nome;

SELECT p.nome,
       COUNT(a.id) AS quantidade_alunos
FROM planos p
INNER JOIN alunos a ON p.id = a.plano_id
GROUP BY p.id, p.nome
HAVING COUNT(a.id) >= 1;

SELECT especialidade,
       ROUND(AVG(salario), 2) AS media_salarial
FROM instrutores
GROUP BY especialidade;

SELECT a.nome,
       COUNT(*) AS quantidade_inscricoes
FROM aulas a
INNER JOIN inscricoes i ON a.id = i.aula_id
WHERE i.status = 'ativa'
GROUP BY a.id, a.nome
HAVING COUNT(*) > 2;

SELECT nome
FROM alunos
WHERE plano_id IN (
    SELECT id
    FROM planos
    WHERE valor_mensal >
          (SELECT AVG(valor_mensal) FROM planos)
);

SELECT nome
FROM instrutores
WHERE id NOT IN (
    SELECT DISTINCT instrutor_id
    FROM aulas
    WHERE instrutor_id IS NOT NULL
);

SELECT nome
FROM instrutores
WHERE id NOT IN (
    SELECT DISTINCT instrutor_id
    FROM aulas
    WHERE instrutor_id IS NOT NULL
);