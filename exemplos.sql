-- ============================================
-- EXEMPLOS DE QUERIES SQL - BEECROWD
-- Tabela: customers
-- ============================================

-- ============================================
-- 1. CONSULTAS BÁSICAS (SELECT)
-- ============================================

-- Selecionar todos os clientes
SELECT * FROM customers;

-- Selecionar apenas nome e cidade
SELECT name, city FROM customers;

-- Selecionar clientes ordenados por nome
SELECT * FROM customers ORDER BY name;

-- Selecionar clientes ordenados por limite de crédito (maior para menor)
SELECT * FROM customers ORDER BY credit_limit DESC;


-- ============================================
-- 2. FILTROS (WHERE)
-- ============================================

-- Clientes do Rio Grande do Sul
SELECT * FROM customers WHERE state = 'RS';

-- Clientes com limite de crédito acima de R$ 1.000
SELECT name, credit_limit FROM customers WHERE credit_limit > 1000;

-- Clientes com limite de crédito entre R$ 700 e R$ 3.000
SELECT name, credit_limit FROM customers 
WHERE credit_limit BETWEEN 700 AND 3000;

-- Clientes de Porto Alegre
SELECT * FROM customers WHERE city = 'Porto Alegre';

-- Clientes que NÃO são do RS
SELECT name, city, state FROM customers WHERE state != 'RS';

-- Clientes do RS OU MG
SELECT name, city, state FROM customers 
WHERE state IN ('RS', 'MG');


-- ============================================
-- 3. BUSCA POR PADRÕES (LIKE)
-- ============================================

-- Clientes cujo nome começa com 'Pedro'
SELECT * FROM customers WHERE name LIKE 'Pedro%';

-- Clientes cujo nome contém 'Santos'
SELECT * FROM customers WHERE name LIKE '%Santos%';

-- Clientes cujo nome termina com 'Rocha'
SELECT * FROM customers WHERE name LIKE '%Rocha';

-- Cidades que começam com 'Porto'
SELECT DISTINCT city FROM customers WHERE city LIKE 'Porto%';


-- ============================================
-- 4. FUNÇÕES DE AGREGAÇÃO
-- ============================================

-- Contar total de clientes
SELECT COUNT(*) as total_clientes FROM customers;

-- Soma total de limites de crédito
SELECT SUM(credit_limit) as credito_total FROM customers;

-- Média de limite de crédito
SELECT AVG(credit_limit) as credito_medio FROM customers;

-- Maior limite de crédito
SELECT MAX(credit_limit) as maior_credito FROM customers;

-- Menor limite de crédito
SELECT MIN(credit_limit) as menor_credito FROM customers;

-- Estatísticas completas
SELECT 
    COUNT(*) as total_clientes,
    SUM(credit_limit) as credito_total,
    AVG(credit_limit) as credito_medio,
    MAX(credit_limit) as maior_credito,
    MIN(credit_limit) as menor_credito
FROM customers;


-- ============================================
-- 5. AGRUPAMENTO (GROUP BY)
-- ============================================

-- Contar clientes por estado
SELECT state, COUNT(*) as total 
FROM customers 
GROUP BY state;

-- Soma de crédito por estado
SELECT state, SUM(credit_limit) as credito_total 
FROM customers 
GROUP BY state
ORDER BY credito_total DESC;

-- Clientes por cidade
SELECT city, COUNT(*) as total, AVG(credit_limit) as credito_medio
FROM customers 
GROUP BY city
ORDER BY total DESC;

-- Estados com mais de 1 cliente (HAVING)
SELECT state, COUNT(*) as total 
FROM customers 
GROUP BY state
HAVING COUNT(*) > 1;


-- ============================================
-- 6. FORMATAÇÃO E FUNÇÕES DE STRING
-- ============================================

-- Nome em maiúsculas
SELECT UPPER(name) as nome_maiusculo FROM customers;

-- Nome em minúsculas
SELECT LOWER(name) as nome_minusculo FROM customers;

-- Primeiras 10 letras do nome
SELECT SUBSTRING(name, 1, 10) as nome_curto FROM customers;

-- Concatenar nome com cidade
SELECT name || ' - ' || city as cliente_cidade FROM customers;

-- Tamanho do nome
SELECT name, LENGTH(name) as tamanho_nome FROM customers;


-- ============================================
-- 7. FORMATAÇÃO DE NÚMEROS
-- ============================================

-- Limite de crédito formatado com 2 casas decimais
SELECT name, ROUND(credit_limit, 2) as credito FROM customers;

-- Limite de crédito arredondado para cima
SELECT name, CEIL(credit_limit) as credito FROM customers;

-- Limite de crédito arredondado para baixo
SELECT name, FLOOR(credit_limit) as credito FROM customers;


-- ============================================
-- 8. CONSULTAS CONDICIONAIS (CASE)
-- ============================================

-- Classificar clientes por limite de crédito
SELECT 
    name,
    credit_limit,
    CASE 
        WHEN credit_limit < 1000 THEN 'Baixo'
        WHEN credit_limit BETWEEN 1000 AND 3000 THEN 'Médio'
        ELSE 'Alto'
    END as categoria
FROM customers;

-- Identificar clientes VIP (crédito > 3000)
SELECT 
    name,
    credit_limit,
    CASE 
        WHEN credit_limit > 3000 THEN 'VIP'
        ELSE 'Regular'
    END as tipo_cliente
FROM customers;


-- ============================================
-- 9. SUBCONSULTAS (SUBQUERIES)
-- ============================================

-- Clientes com crédito acima da média
SELECT name, credit_limit 
FROM customers 
WHERE credit_limit > (SELECT AVG(credit_limit) FROM customers);

-- Cliente com maior limite de crédito
SELECT name, credit_limit 
FROM customers 
WHERE credit_limit = (SELECT MAX(credit_limit) FROM customers);

-- Clientes do estado com mais clientes
SELECT * FROM customers 
WHERE state = (
    SELECT state 
    FROM customers 
    GROUP BY state 
    ORDER BY COUNT(*) DESC 
    LIMIT 1
);


-- ============================================
-- 10. CONSULTAS AVANÇADAS
-- ============================================

-- Ranking de clientes por crédito
SELECT 
    name, 
    credit_limit,
    RANK() OVER (ORDER BY credit_limit DESC) as ranking
FROM customers;

-- Clientes com numeração sequencial
SELECT 
    ROW_NUMBER() OVER (ORDER BY name) as numero,
    name,
    city
FROM customers;

-- Diferença do crédito em relação à média
SELECT 
    name,
    credit_limit,
    ROUND(credit_limit - AVG(credit_limit) OVER (), 2) as diferenca_media
FROM customers;


-- ============================================
-- 11. INSERÇÃO DE DADOS
-- ============================================

-- Inserir um novo cliente
INSERT INTO customers (id, name, street, city, state, credit_limit) 
VALUES (6, 'Maria Silva', 'Rua das Flores', 'São Paulo', 'SP', 5000.00);

-- Inserir múltiplos clientes
INSERT INTO customers (id, name, street, city, state, credit_limit) VALUES
(7, 'João Pereira', 'Av. Brasil', 'Rio de Janeiro', 'RJ', 2500.00),
(8, 'Ana Costa', 'Rua XV de Novembro', 'Curitiba', 'PR', 3200.00);


-- ============================================
-- 12. ATUALIZAÇÃO DE DADOS
-- ============================================

-- Aumentar o limite de crédito de um cliente específico
UPDATE customers 
SET credit_limit = 1000.00 
WHERE id = 1;

-- Aumentar 10% no crédito de todos os clientes do RS
UPDATE customers 
SET credit_limit = credit_limit * 1.10 
WHERE state = 'RS';

-- Atualizar múltiplos campos
UPDATE customers 
SET street = 'Nova Rua', city = 'Nova Cidade' 
WHERE id = 2;


-- ============================================
-- 13. EXCLUSÃO DE DADOS
-- ============================================

-- Deletar um cliente específico
DELETE FROM customers WHERE id = 6;

-- Deletar clientes com crédito abaixo de 500
DELETE FROM customers WHERE credit_limit < 500;

-- CUIDADO: Deletar todos os registros (use com cautela!)
-- DELETE FROM customers;


-- ============================================
-- 14. CONSULTAS ÚTEIS PARA BEECROWD
-- ============================================

-- Formato típico de saída do Beecrowd (colunas específicas)
SELECT name, city FROM customers ORDER BY name;

-- Saída com alias (renomear colunas)
SELECT 
    name AS "Nome do Cliente",
    credit_limit AS "Limite"
FROM customers;

-- Remover duplicatas
SELECT DISTINCT state FROM customers ORDER BY state;

-- Limitar número de resultados
SELECT * FROM customers LIMIT 3;

-- Pular primeiros N resultados (paginação)
SELECT * FROM customers OFFSET 2 LIMIT 3;


-- ============================================
-- 15. COMANDOS ÚTEIS DO PSQL (não são SQL)
-- ============================================

-- Listar todas as tabelas
-- \dt

-- Descrever estrutura da tabela customers
-- \d customers

-- Listar todos os bancos de dados
-- \l

-- Sair do psql
-- \q

-- Limpar a tela
-- \! clear  (Linux/Mac)
-- \! cls    (Windows)


-- ============================================
-- DICAS PARA BEECROWD
-- ============================================

-- 1. Sempre use ORDER BY quando a ordem importa
-- 2. Atenção ao formato de saída (espaços, vírgulas, etc.)
-- 3. Use ROUND() para formatar números decimais
-- 4. Teste suas queries localmente antes de submeter
-- 5. Leia atentamente o formato de saída esperado
-- 6. Use alias (AS) para renomear colunas conforme solicitado
-- 7. DISTINCT remove duplicatas
-- 8. LIMIT restringe o número de resultados
