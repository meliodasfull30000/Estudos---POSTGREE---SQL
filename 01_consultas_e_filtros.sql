-- ============================================================================
-- MÓDULOS 4 e 5: CONSULTAS BÁSICAS, ORDENAÇÃO E FILTROS AVANÇADOS
-- Banco de Dados: Base relacional de vendas (Customers, Products, Orders)
-- ============================================================================

-- 1. Seleção de colunas específicas
SELECT "CustomerName", "City", "Country"
FROM public."Customers";

-- 2. Ordenação e limitação de resultados (Top 10 produtos mais caros)
SELECT "ProductName", "Price"
FROM public."Products"
ORDER BY "Price" DESC
LIMIT 10;

-- 3. Filtro combinando operadores lógicos (AND, OR e parênteses)
SELECT *
FROM public."Customers"
WHERE "Country" = 'Germany'
  AND ("City" = 'Berlin' OR "City" = 'Aachen');

-- 4. Filtro de múltiplos valores com IN e negação com NOT
SELECT "CustomerName", "Country"
FROM public."Customers"
WHERE "Country" IN ('Brazil', 'Mexico', 'Argentina')
  AND NOT "City" = 'São Paulo';

-- 5. Filtro de faixa de valores com BETWEEN
SELECT "ProductName", "Price"
FROM public."Products"
WHERE "Price" BETWEEN 20 AND 50
ORDER BY "Price" ASC;

-- 6. Busca por padrões de texto com LIKE
SELECT "CustomerName", "ContactName"
FROM public."Customers"
WHERE "CustomerName" LIKE 'B%';
