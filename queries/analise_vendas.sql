/*
 * Script de Tratamento e Modelagem de Dados - Análise Executiva de Vendas
 * Objetivo: Limpeza de dados brutos e criação de modelo dimensional (Star Schema)
 * Autor: Desenvolvedor (ADS)
 */

-- 1. Configuração Inicial
CREATE DATABASE IF NOT EXISTS vendas_analise;
USE vendas_analise;

-- 2. Tratamento da Tabela Fato Original (Conversão de datas)
ALTER TABLE tb_vendas ADD COLUMN `Order Date Nova` DATE;
UPDATE tb_vendas SET `Order Date Nova` = STR_TO_DATE(`Order Date`, '%d/%m/%Y');

ALTER TABLE tb_vendas ADD COLUMN `Ship Date Nova` DATE;
UPDATE tb_vendas SET `Ship Date Nova` = STR_TO_DATE(`Ship Date`, '%d/%m/%Y');

-- Ajuste final das colunas de data
ALTER TABLE tb_vendas 
    DROP COLUMN `Order Date`, 
    DROP COLUMN `Ship Date`,
    CHANGE COLUMN `Order Date Nova` `Order Date` DATE,
    CHANGE COLUMN `Ship Date Nova` `Ship Date` DATE;

-- 3. Criação das Tabelas Dimensão (Modelagem Star Schema)

-- Dimensão Produtos
DROP TABLE IF EXISTS dim_produtos;
CREATE TABLE dim_produtos AS SELECT DISTINCT
    `Product ID` AS id_produto,
    MAX(Category) AS categoria,
    MAX(`Sub-Category`) AS sub_categoria,
    MAX(`Product Name`) AS nome_produto
FROM tb_vendas
GROUP BY `Product ID`;

ALTER TABLE dim_produtos MODIFY COLUMN id_produto VARCHAR(50) NOT NULL;
ALTER TABLE dim_produtos ADD PRIMARY KEY (id_produto);

-- Dimensão Geografia
CREATE TABLE dim_geografia AS SELECT
    CONCAT(Country, '-', State, '-', City, '-', `Postal Code`) AS id_geografia,
    Country AS pais,
    State AS estado,
    City AS cidade,
    `Postal Code` AS codigo_postal,
    Region AS regiao
FROM tb_vendas
GROUP BY pais, estado, cidade, codigo_postal, regiao;

ALTER TABLE dim_geografia MODIFY COLUMN id_geografia VARCHAR(100) NOT NULL;
ALTER TABLE dim_geografia ADD PRIMARY KEY (id_geografia);

-- Dimensão Clientes
CREATE TABLE dim_clientes AS SELECT DISTINCT
    `Customer ID` AS id_cliente,
    `Customer Name` AS nome_cliente,
    Segment AS segmento
FROM tb_vendas;

ALTER TABLE dim_clientes MODIFY COLUMN id_cliente VARCHAR(50) NOT NULL;
ALTER TABLE dim_clientes ADD PRIMARY KEY (id_cliente);

-- 4. Criação da Tabela Fato Consolidada
CREATE TABLE fat_vendas AS SELECT
    v.`Row ID` AS id_venda,
    c.id_cliente,
    p.id_produto,
    g.id_geografia,
    v.`Order Date` AS data_pedido,
    v.`Ship Date` AS data_envio,
    v.`Ship Mode` AS modo_envio,
    v.Sales AS valor_venda
FROM tb_vendas v
LEFT JOIN dim_clientes c ON v.`Customer ID` = c.id_cliente
LEFT JOIN dim_produtos p ON v.`Product ID` = p.id_produto
LEFT JOIN dim_geografia g ON v.Country = g.pais AND v.City = g.cidade AND v.`Postal Code` = g.codigo_postal;

-- 5. Finalização: Integridade Referencial
ALTER TABLE fat_vendas ADD PRIMARY KEY (id_venda);
ALTER TABLE fat_vendas ADD CONSTRAINT fk_cliente FOREIGN KEY (id_cliente) REFERENCES dim_clientes(id_cliente);
ALTER TABLE fat_vendas ADD CONSTRAINT fk_produto FOREIGN KEY (id_produto) REFERENCES dim_produtos(id_produto);
ALTER TABLE fat_vendas ADD CONSTRAINT fk_geografia FOREIGN KEY (id_geografia) REFERENCES dim_geografia(id_geografia);

-- Fim do Script
