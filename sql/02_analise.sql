-- =====================================================
-- Projeto: EDA Superstore - Análise de Quedas de Vendas
-- =====================================================

-- ============ 1. Vendas totais por mês/ano

SELECT 
    YEAR(Data_Pedido) AS Ano,
    MONTH(Data_Pedido) AS Mes,
    SUM(Vendas) AS Total_Vendas
FROM vendas
GROUP BY YEAR(Data_Pedido), MONTH(Data_Pedido)
ORDER BY Ano, Mes;



-- ============ 2. Vendas por região

SELECT 
    Regiao,
    SUM(Vendas) AS Total_Vendas,
    COUNT(*) AS Qtd_Pedidos
FROM vendas
GROUP BY Regiao
ORDER BY Total_Vendas DESC;



-- ============ 3. Vendas por categoria e subcategoria

SELECT 
    Categoria,
    Subcategoria,
    SUM(Vendas) AS Total_Vendas,
    SUM(Lucro) AS Lucro_Total
FROM vendas
GROUP BY Categoria, Subcategoria
ORDER BY Total_Vendas DESC;



-- ============ 4. Ticket médio por mês

SELECT 
    YEAR(Data_Pedido) AS Ano,
    MONTH(Data_Pedido) AS Mes,
    SUM(Vendas) AS Total_Vendas,
    COUNT(DISTINCT ID_Pedido) AS Qtd_Pedidos,
    SUM(Vendas) / COUNT(DISTINCT ID_Pedido) AS Ticket_Medio
FROM vendas
GROUP BY YEAR(Data_Pedido), MONTH(Data_Pedido)
ORDER BY Ano, Mes;



-- ============ 5. Comparativo mês a mês (MoM) usando função de janela LAG()

WITH vendas_mensais AS (
    SELECT 
        YEAR(Data_Pedido) AS Ano,
        MONTH(Data_Pedido) AS Mes,
        SUM(Vendas) AS Total_Vendas
    FROM vendas
    GROUP BY YEAR(Data_Pedido), MONTH(Data_Pedido)
)
SELECT 
    Ano,
    Mes,
    Total_Vendas,
    LAG(Total_Vendas) OVER (ORDER BY Ano, Mes) AS Vendas_Mes_Anterior,
    Total_Vendas - LAG(Total_Vendas) OVER (ORDER BY Ano, Mes) AS Variacao_Absoluta,
    ROUND(
        (Total_Vendas - LAG(Total_Vendas) OVER (ORDER BY Ano, Mes)) 
        / LAG(Total_Vendas) OVER (ORDER BY Ano, Mes) * 100, 2
    ) AS Variacao_Percentual
FROM vendas_mensais
ORDER BY Ano, Mes;