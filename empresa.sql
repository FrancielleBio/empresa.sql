-- ==========================================
-- EXERCÍCIO 1 - CRIAÇÃO DO BANCO E TABELAS
-- ==========================================

CREATE DATABASE Empresa;

USE Empresa;

CREATE TABLE Funcionarios (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    cargo VARCHAR(100) NOT NULL
);

CREATE TABLE Salarios (
    id INT AUTO_INCREMENT PRIMARY KEY,
    funcionario_id INT NOT NULL,
    salario DECIMAL(10,2) NOT NULL,
    data_pagamento DATE NOT NULL,
    FOREIGN KEY (funcionario_id)
        REFERENCES Funcionarios(id)
);

-- ==========================================
-- EXERCÍCIO 2 - CRUD
-- ==========================================

-- Inserindo funcionários

INSERT INTO Funcionarios (nome, cargo) VALUES
('João Silva', 'Analista'),
('Maria Souza', 'Gerente'),
('Pedro Santos', 'Analista'),
('Ana Oliveira', 'Desenvolvedora'),
('Carlos Lima', 'Desenvolvedor');

-- Inserindo salários

INSERT INTO Salarios (funcionario_id, salario, data_pagamento) VALUES
(1, 3500.00, '2026-06-01'),
(2, 7000.00, '2026-06-01'),
(3, 3800.00, '2026-06-01'),
(4, 5000.00, '2026-06-01'),
(5, 5200.00, '2026-06-01');

-- Atualizando salário de um funcionário

UPDATE Salarios
SET salario = 4000.00
WHERE funcionario_id = 1;

-- Excluindo salário do funcionário 5

DELETE FROM Salarios
WHERE funcionario_id = 5;

-- Excluindo funcionário 5

DELETE FROM Funcionarios
WHERE id = 5;

-- Listando funcionários e salários

SELECT
    f.id,
    f.nome,
    f.cargo,
    s.salario
FROM Funcionarios f
INNER JOIN Salarios s
    ON f.id = s.funcionario_id;

-- ==========================================
-- EXERCÍCIO 3 - AGRUPAMENTO DE DADOS
-- ==========================================

SELECT
    f.cargo,
    AVG(s.salario) AS salario_medio
FROM Funcionarios f
INNER JOIN Salarios s
    ON f.id = s.funcionario_id
GROUP BY f.cargo;

-- ==========================================
-- EXERCÍCIO 4 - JUNÇÃO DE DADOS
-- ==========================================

SELECT
    f.nome,
    f.cargo,
    s.salario,
    s.data_pagamento
FROM Funcionarios f
INNER JOIN Salarios s
    ON f.id = s.funcionario_id;