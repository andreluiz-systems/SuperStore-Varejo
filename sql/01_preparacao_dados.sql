-- =====================================================
-- Projeto: EDA Superstore - Preparação e Correção de Dados
-- =====================================================

-- Criação do banco de dados

CREATE DATABASE SuperStore;
GO

-- ================================================================================

-- Correção do bug de decimal na importação do CSV
-- (o wizard de importação leu "." como separador de milhar
-- em vez de decimal, inflando os valores)

-- ================================================================================

-- As colunas foram reimportadas como texto (nvarchar) para preservar
-- o valor original do CSV, depois convertidas via CAST:

ALTER TABLE vendas ADD Sales_num FLOAT, Discount_num FLOAT, Profit_num FLOAT;
GO

UPDATE vendas SET 
  Sales_num = CAST(Sales AS FLOAT),
  Discount_num = CAST(Discount AS FLOAT),
  Profit_num = CAST(Profit AS FLOAT);
GO

ALTER TABLE vendas DROP COLUMN Sales, Discount, Profit;
GO


-- ================================================================================
-- Tradução das colunas para português
-- ================================================================================

EXEC sp_rename 'vendas.Sales_num', 'Vendas', 'COLUMN';
EXEC sp_rename 'vendas.Discount_num', 'Desconto', 'COLUMN';
EXEC sp_rename 'vendas.Profit_num', 'Lucro', 'COLUMN';
EXEC sp_rename 'vendas.Row_ID', 'ID_Linha', 'COLUMN';
EXEC sp_rename 'vendas.Order_ID', 'ID_Pedido', 'COLUMN';
EXEC sp_rename 'vendas.Order_Date', 'Data_Pedido', 'COLUMN';
EXEC sp_rename 'vendas.Ship_Date', 'Data_Envio', 'COLUMN';
EXEC sp_rename 'vendas.Ship_Mode', 'Modo_Envio', 'COLUMN';
EXEC sp_rename 'vendas.Customer_ID', 'ID_Cliente', 'COLUMN';
EXEC sp_rename 'vendas.Customer_Name', 'Nome_Cliente', 'COLUMN';
EXEC sp_rename 'vendas.Segment', 'Segmento', 'COLUMN';
EXEC sp_rename 'vendas.Country', 'Pais', 'COLUMN';
EXEC sp_rename 'vendas.City', 'Cidade', 'COLUMN';
EXEC sp_rename 'vendas.State', 'Estado', 'COLUMN';
EXEC sp_rename 'vendas.Postal_Code', 'CEP', 'COLUMN';
EXEC sp_rename 'vendas.Region', 'Regiao', 'COLUMN';
EXEC sp_rename 'vendas.Product_ID', 'ID_Produto', 'COLUMN';
EXEC sp_rename 'vendas.Category', 'Categoria', 'COLUMN';
EXEC sp_rename 'vendas.Sub_Category', 'Subcategoria', 'COLUMN';
EXEC sp_rename 'vendas.Product_Name', 'Nome_Produto', 'COLUMN';
EXEC sp_rename 'vendas.Quantity', 'Quantidade', 'COLUMN';
GO


-- ================================================================================
-- Validação da qualidade dos dados
-- ================================================================================

SELECT COUNT(*) AS total_linhas FROM vendas;                       -- esperado: 9994
SELECT COUNT(*) AS profit_nulos FROM vendas WHERE Lucro IS NULL;   -- esperado: 0
SELECT SUM(Vendas) AS total_geral FROM vendas;                     -- esperado: ~2.297.200,86