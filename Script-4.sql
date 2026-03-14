-- Verificando estrutura 

show tables;

describe data_product;

-- 10 produtos mais caros

SELECT 
   PRODUCT_NAME,
   PRODUCT_VAL
FROM data_product
   order BY 
   PRODUCT_VAL DESC
LIMIT 10;
   
-- Consulta as sessões de departamentos de 'bebidas' e 'padaria'

SELECT DISTINCT
    DEP_NAME AS Departamento,
    SECTION_NAME AS Secao
FROM 
    data_product
WHERE 
    DEP_NAME IN ('BEBIDAS', 'PADARIA')
ORDER BY 
    Departamento, Secao;


-- Consulta para o total de vendas de produtos por Área de Negócios no 1º trimestre de 2019
-- Verificando colunas de data_store_cad

describe data_store_cad;

-- Verificar se há vendas no 1º trimestre de 2019

SELECT 
    COUNT(*) AS Total_Registros,
    MIN(DATE) AS Data_Mais_Antiga,
    MAX(DATE) AS Data_Mais_Recente,
    COUNT(DISTINCT STORE_CODE) AS Lojas_com_Venda,
    COUNT(DISTINCT PRODUCT_CODE) AS Produtos_Vendidos,
    SUM(SALES_VALUE) AS Valor_Total_Vendas
FROM data_product_sales
WHERE DATE BETWEEN '2019-01-01' AND '2019-03-31';

-- Ver os primeiros registros para entender o formato da data

SELECT 
    DATE,
    STORE_CODE,
    PRODUCT_CODE,
    SALES_VALUE
FROM data_product_sales
LIMIT 10;

-- Lojas que aparecem nas vendas do 1º trimestre?

SELECT DISTINCT 
    DPS.STORE_CODE,
    COUNT(*) AS Quantidade_Vendas
FROM data_product_sales DPS
WHERE DPS.DATE BETWEEN '2019-01-01' AND '2019-03-31'
GROUP BY DPS.STORE_CODE;

-- Verificar se as lojas que venderam estão cadastradas - OK

SELECT 
    DSC.STORE_CODE,
    DSC.STORE_NAME,
    DSC.END_DATE,
    DSC.BUSINESS_NAME,
    DSC.BUSINESS_CODE
FROM data_store_cad DSC
WHERE DSC.STORE_CODE IN (1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20)
ORDER BY DSC.STORE_CODE;

-- Verificar se os STORE_CODE das vendas existem na tabela de cadastro

SELECT 
    DPS.STORE_CODE AS Store_Vendas,
    DSC.STORE_CODE AS Store_Cadastro,
    DSC.BUSINESS_NAME
FROM 
    (SELECT DISTINCT STORE_CODE FROM data_product_sales WHERE DATE BETWEEN '2019-01-01' AND '2019-03-31') DPS
    LEFT JOIN data_store_cad DSC ON DPS.STORE_CODE = DSC.STORE_CODE
ORDER BY DPS.STORE_CODE;

-- Falta de integridade referencial entre as tabelas - ajuste final

SELECT 
    DSC.BUSINESS_NAME AS Area_Negocio,
    DSC.BUSINESS_CODE AS Codigo_Area,
    SUM(DPS.SALES_VALUE) * 5.00 AS Total_Vendas_BRL,
    COUNT(DISTINCT DPS.PRODUCT_CODE) AS Produtos_Vendidos,
    SUM(DPS.SALES_QTY) AS Quantidade_Itens,
    COUNT(DISTINCT DPS.STORE_CODE) AS Lojas_Ativas
FROM
    data_product_sales DPS
    LEFT JOIN data_store_cad DSC 
        ON DPS.STORE_CODE = DSC.STORE_CODE
WHERE
    DPS.DATE BETWEEN '2019-01-01' AND '2019-03-31'
GROUP BY
    DSC.BUSINESS_NAME,
    DSC.BUSINESS_CODE
ORDER BY
    Total_Vendas_BRL DESC;

# Extração para visualização IMDB Moveis

SELECT * FROM IMDB_movies;













