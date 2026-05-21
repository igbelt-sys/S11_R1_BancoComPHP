CREATE DATABASE crud;

\c crud

CREATE TABLE alunos (
    id SERIAL PRIMARY KEY,
    nome TEXT NOT NULL,
    sobrenome TEXT NOT NULL,
    data_nascimento DATE NOT NULL,
    turma TEXT NOT NULL,
    ativo BOOLEAN NOT NULL DEFAULT true
);

INSERT INTO alunos (
    nome,
    sobrenome,
    data_nascimento,
    turma,
    ativo
) VALUES
    ('Joao', 'Silva', '2018-05-16', 'I2D35A', true),
    ('Maria', 'Souza', '2017-09-21', 'I2D35B', true);

SELECT * FROM alunos;

UPDATE alunos
SET turma = 'I2D35C',
    ativo = false
WHERE id = 2;

SELECT * FROM alunos WHERE id = 2;
