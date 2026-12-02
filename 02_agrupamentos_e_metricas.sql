-- ============================================================================
-- MÓDULO 5: FUNÇÕES DE AGREGAÇÃO, GROUP BY E HAVING
-- ============================================================================

-- 1. Contagem de clientes por país (ordenado do maior para o menor)
SELECT "Country", COUNT("CustomerID") AS total_clientes
FROM public."Customers"
GROUP BY "Country"
ORDER BY total_clientes DESC;

-- 2. Países com mais de 5 clientes cadastrados (uso de HAVING)
SELECT "Country", COUNT("CustomerID") AS total_clientes
FROM public."Customers"
GROUP BY "Country"
HAVING COUNT("CustomerID") > 5
ORDER BY total_clientes DESC;

-- 3. Métricas de preço por categoria de produto
SELECT 
    "CategoryID",
    COUNT("ProductID") AS qtd_produtos,
    ROUND(AVG("Price"), 2) AS preco_medio,
    MIN("Price") AS menor_preco,
    MAX("Price") AS maior_preco
FROM public."Products"
GROUP BY "CategoryID"
HAVING AVG("Price") > 25
ORDER BY preco_medio DESC;
