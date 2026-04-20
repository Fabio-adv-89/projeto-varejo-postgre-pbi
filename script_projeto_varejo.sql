-- ==============================================================================
-- PROJETO DE ANÁLISE DE VENDAS - VAREJO (DADOS REAIS)
-- BANCO DE DATOS: PostgreSQL
-- ANALISTA: Fábio
-- ==============================================================================

-- 1. CRIAÇÃO DA ESTRUTURA (STAR SCHEMA)
CREATE TABLE dim_vendedores (
    id_vendedor INTEGER PRIMARY KEY,
    nome_vendedor VARCHAR(100),
    unidade VARCHAR(50)
);

CREATE TABLE dim_produtos (
    id_produto INTEGER PRIMARY KEY,
    nome_produto VARCHAR(100),
    categoria VARCHAR(50)
);

CREATE TABLE fato_vendas (
    id_venda INTEGER PRIMARY KEY,
    id_cliente INTEGER,
    id_produto INTEGER REFERENCES dim_produtos(id_produto),
    id_vendedor INTEGER REFERENCES dim_vendedores(id_vendedor),
    data_venda DATE,
    quantidade INTEGER,
    valor_unitario DECIMAL(10,2)
);

-- 2. POPULANDO DIMENSÕES (IDs SEQUENCIAIS DO 1 AO 15)
INSERT INTO dim_vendedores (id_vendedor, nome_vendedor, unidade) VALUES
(1, 'Ricardo Silva', 'Sul'), (2, 'Cláudia Ramos', 'Sudeste'), (3, 'Roberto Dias', 'Sudeste'),
(4, 'Paula Souza', 'Sul'), (5, 'André Costa', 'Sul'), (6, 'Juliana Paes', 'Sul'),
(7, 'Marcos Mion', 'Sudeste'), (8, 'Camila Coelho', 'Sul'), (9, 'Rodrigo Hilbert', 'Sul'),
(10, 'Ana Maria Braga', 'Sudeste'), (11, 'Luciano Huck', 'Sudeste'), (12, 'Marta Silva', 'Sul'),
(13, 'Gabriel Medina', 'Sul'), (14, 'Ivete Sangalo', 'Sudeste'), (15, 'Casimiro Miguel', 'Sudeste');

INSERT INTO dim_produtos (id_produto, nome_produto, categoria) VALUES
(1, 'Mousepad Extra Large', 'Acessórios'), (2, 'Headset 7.1 Wireless', 'Acessórios'),
(3, 'Cabo HDMI 2.1 Gold', 'Acessórios'), (4, 'Suporte para Monitor', 'Acessórios'),
(5, 'Teclado Mecânico RGB', 'Acessórios'), (6, 'Webcam 4K Professional', 'Acessórios'),
(7, 'Monitor 27" 144Hz', 'Acessórios'), (8, 'Cadeira Gamer Ergônomica', 'Acessórios'),
(9, 'Microfone Condensador', 'Acessórios'), (10, 'SSD 1TB NVMe', 'Acessórios');

-- 3. CARGA DA TABELA FATO (92 REGISTROS COM IDs AJUSTADOS)
INSERT INTO fato_vendas (id_venda, id_cliente, id_produto, id_vendedor, data_venda, quantidade, valor_unitario) VALUES
(1, 1, 1, 1, '2024-01-10', 1, 4500.00), (2, 2, 2, 2, '2024-01-15', 2, 1800.00),
(3, 3, 3, 3, '2024-01-20', 1, 1200.00), (4, 4, 4, 2, '2024-02-05', 1, 1500.00),
(5, 5, 1, 1, '2024-02-12', 1, 4600.00), (6, 1, 5, 1, '2024-02-18', 3, 600.00),
(7, 2, 3, 3, '2024-02-25', 1, 1250.00), (8, 6, 6, 4, '2024-03-05', 2, 350.00),
(9, 7, 7, 5, '2024-03-10', 1, 1200.00), (10, 8, 1, 1, '2024-03-15', 1, 4500.00),
(11, 9, 8, 2, '2024-04-02', 10, 80.00), (12, 10, 10, 3, '2024-04-10', 3, 450.00),
(13, 1, 2, 4, '2024-04-15', 1, 1900.00), (14, 2, 3, 5, '2024-05-05', 2, 1300.00),
(15, 6, 9, 1, '2024-05-12', 1, 450.00), (16, 7, 1, 2, '2024-05-20', 1, 4600.00),
(17, 1, 5, 1, '2024-02-05', 2, 600.00), (18, 3, 1, 3, '2024-02-12', 1, 4500.00),
(19, 5, 8, 2, '2024-02-18', 10, 80.00), (20, 7, 3, 3, '2024-02-22', 1, 1200.00),
(21, 9, 7, 4, '2024-02-26', 1, 1200.00), (22, 2, 1, 1, '2024-03-02', 1, 4500.00),
(23, 4, 10, 2, '2024-03-05', 1, 4600.00), (24, 6, 2, 4, '2024-03-10', 2, 1800.00),
(25, 8, 8, 5, '2024-03-15', 15, 80.00), (26, 10, 4, 3, '2024-03-20', 1, 1500.00),
(27, 1, 6, 1, '2024-03-25', 3, 350.00), (28, 3, 9, 3, '2024-03-28', 2, 450.00),
(29, 5, 1, 1, '2024-04-02', 1, 4500.00), (30, 7, 1, 2, '2024-04-05', 1, 4600.00),
(31, 9, 8, 4, '2024-04-10', 25, 80.00), (32, 2, 3, 3, '2024-04-12', 2, 1200.00),
(33, 4, 5, 4, '2024-04-18', 4, 600.00), (34, 6, 7, 5, '2024-04-22', 1, 1200.00),
(35, 8, 10, 1, '2024-04-26', 1, 4600.00), (36, 10, 2, 2, '2024-04-29', 1, 1800.00),
(37, 1, 8, 1, '2024-05-02', 30, 80.00), (38, 3, 1, 3, '2024-05-05', 1, 4500.00),
(39, 5, 4, 2, '2024-05-10', 1, 1500.00), (40, 7, 6, 2, '2024-05-15', 5, 350.00),
(41, 9, 9, 4, '2024-05-20', 2, 450.00), (42, 2, 3, 5, '2024-05-25', 2, 1200.00),
(43, 4, 10, 1, '2024-05-28', 1, 4600.00), (44, 6, 1, 2, '2024-05-30', 1, 4500.00),
(45, 8, 1, 3, '2024-06-02', 1, 4500.00), (46, 10, 2, 5, '2024-06-05', 1, 1800.00),
(47, 1, 8, 1, '2024-06-08', 40, 80.00), (48, 3, 5, 3, '2024-06-12', 3, 600.00),
(49, 5, 7, 2, '2024-06-15', 2, 1200.00), (50, 7, 9, 2, '2024-06-18', 4, 450.00),
(51, 9, 10, 4, '2024-06-22', 1, 4600.00), (52, 2, 4, 5, '2024-06-25', 2, 1500.00),
(53, 4, 6, 1, '2024-06-28', 8, 350.00), (54, 6, 3, 2, '2024-06-30', 2, 1200.00),
(55, 1, 1, 1, '2024-07-01', 1, 4500.00), (56, 2, 10, 2, '2024-07-02', 2, 4600.00),
(57, 3, 8, 3, '2024-07-03', 50, 80.00), (58, 4, 2, 4, '2024-07-04', 1, 1800.00),
(59, 5, 3, 5, '2024-07-05', 3, 1200.00), (60, 6, 7, 1, '2024-07-07', 2, 1200.00),
(61, 7, 5, 2, '2024-07-08', 6, 600.00), (62, 8, 9, 3, '2024-07-10', 5, 450.00),
(63, 9, 1, 4, '2024-07-12', 1, 4500.00), (64, 10, 8, 5, '2024-07-14', 20, 80.00),
(65, 1, 4, 1, '2024-07-15', 2, 1500.00), (66, 2, 6, 2, '2024-07-17', 15, 350.00),
(67, 3, 10, 3, '2024-07-18', 1, 4600.00), (68, 4, 8, 4, '2024-07-20', 30, 80.00),
(69, 5, 1, 5, '2024-07-21', 1, 4500.00), (70, 6, 2, 1, '2024-07-23', 2, 1800.00),
(71, 7, 3, 2, '2024-07-25', 1, 1200.00), (72, 8, 5, 3, '2024-07-26', 4, 600.00),
(73, 9, 7, 4, '2024-07-28', 2, 1200.00), (74, 10, 9, 5, '2024-07-30', 4, 450.00),
(75, 1, 8, 1, '2024-07-31', 60, 80.00), (76, 2, 1, 2, '2024-07-31', 1, 4600.00),
(77, 1, 1, 1, '2024-08-05', 1, 4500.00), (78, 2, 2, 2, '2024-08-10', 1, 1800.00),
(79, 3, 3, 3, '2024-08-15', 2, 1200.00), (80, 4, 4, 2, '2024-08-20', 1, 1500.00),
(81, 1, 1, 6, '2024-08-10', 2, 450.00), (82, 2, 2, 7, '2024-08-11', 1, 1200.00),
(83, 3, 3, 8, '2024-08-12', 3, 300.00), (84, 4, 4, 9, '2024-08-13', 1, 850.00),
(85, 5, 5, 10, '2024-08-14', 2, 150.00), (86, 6, 1, 11, '2024-08-15', 1, 2100.00),
(87, 7, 2, 12, '2024-08-16', 5, 100.00), (88, 8, 3, 13, '2024-08-17', 1, 1300.00),
(89, 9, 4, 14, '2024-08-18', 2, 600.00), (90, 10, 5, 15, '2024-08-19', 1, 900.00),
(91, 11, 3, 3, '2024-08-02', 2, 600.00), (92, 12, 4, 4, '2024-08-05', 1, 1500.00);

-- 4. CONSULTAS ANALÍTICAS (KPIs DO DASHBOARD)
-- [As mesmas queries anteriores para validação final]
-- ------------------------------------------------------------------------------
-- 4. CONSULTAS ANALÍTICAS (PERGUNTAS DE NEGÓCIO)
-- ------------------------------------------------------------------------------

-- PERGUNTA 1: QUAL O FATURAMENTO TOTAL ACUMULADO?
-- Objetivo: Validar o KPI principal de faturamento do Dashboard (R$ 30.500,00).
SELECT 
    SUM(quantidade * valor_unitario) AS faturamento_total 
FROM fato_vendas;


-- PERGUNTA 2: QUAL O RANKING DE PERFORMANCE POR VENDEDOR?
-- Objetivo: Identificar quem são os maiores geradores de receita e a participação de cada um.
SELECT 
    v.nome_vendedor, 
    SUM(f.quantidade * f.valor_unitario) AS total_vendido,
    ROUND((SUM(f.quantidade * f.valor_unitario) / (SELECT SUM(quantidade * valor_unitario) FROM fato_vendas) * 100), 2) AS percentual_participacao
FROM fato_vendas f
JOIN dim_vendedores v ON f.id_vendedor = v.id_vendedor
GROUP BY v.nome_vendedor
ORDER BY total_vendido DESC;


-- PERGUNTA 3: QUAIS PRODUTOS SÃO OS MAIS RELEVANTES (ANÁLISE DE RECEITA)?
-- Objetivo: Identificar os produtos "carro-chefe" para estratégias de estoque e marketing.
SELECT 
    p.nome_produto, 
    p.categoria,
    SUM(f.quantidade * f.valor_unitario) AS receita_por_produto,
    SUM(f.quantidade) AS total_unidades_vendidas
FROM fato_vendas f
JOIN dim_produtos p ON f.id_produto = p.id_produto
GROUP BY p.nome_produto, p.categoria
ORDER BY receita_por_produto DESC;


-- PERGUNTA 4: QUAL O TICKET MÉDIO E VOLUME DE VENDAS?
-- Objetivo: Entender o valor médio gasto por pedido e o fluxo total de transações.
SELECT 
    COUNT(id_venda) AS total_pedidos,
    SUM(quantidade) AS total_itens_vendidos,
    ROUND(AVG(quantidade * valor_unitario), 2) AS ticket_medio_por_venda
FROM fato_vendas;


-- PERGUNTA 5: QUAL A EVOLUÇÃO MENSAL DO FATURAMENTO?
-- Objetivo: Identificar sazonalidade e tendências de crescimento ao longo do tempo.
SELECT 
    TO_CHAR(data_venda, 'YYYY-MM') AS mes_referencia,
    SUM(quantidade * valor_unitario) AS faturamento_mensal
FROM fato_vendas
GROUP BY mes_referencia
ORDER BY mes_referencia;

