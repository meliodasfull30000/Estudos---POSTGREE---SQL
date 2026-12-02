-- ============================================================================
-- MÓDULO 6: RELACIONAMENTO ENTRE TABELAS (JOINS) E ALIASES
-- ============================================================================

-- 1. INNER JOIN: Pedidos com dados dos respectivos clientes
SELECT 
    o."OrderID",
    o."OrderDate",
    c."CustomerName",
    c."Country"
FROM public."Orders" AS o
INNER JOIN public."Customers" AS c
    ON o."CustomerID" = c."CustomerID";

-- 2. INNER JOIN múltiplo: Pedidos, Clientes e Funcionários responsáveis
SELECT 
    o."OrderID",
    c."CustomerName",
    e."FirstName" || ' ' || e."LastName" AS vendedor_responsavel
FROM public."Orders" AS o
INNER JOIN public."Customers" AS c
    ON o."CustomerID" = c."CustomerID"
INNER JOIN public."Employees" AS e
    ON o."EmployeeID" = e."EmployeeID";

-- 3. LEFT JOIN: Todos os clientes, incluindo aqueles sem pedidos registrados
SELECT 
    c."CustomerName",
    o."OrderID"
FROM public."Customers" AS c
LEFT JOIN public."Orders" AS o
    ON c."CustomerID" = o."CustomerID"
WHERE o."OrderID" IS NULL;

-- 4. FULL JOIN: Todos os clientes e todos os pedidos (com e sem correspondência)
SELECT 
    c."CustomerName",
    o."OrderID"
FROM public."Customers" AS c
FULL JOIN public."Orders" AS o
    ON c."CustomerID" = o."CustomerID";
