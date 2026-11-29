SELECT
    MONTH(OrderDate) AS MES,
    YEAR(OrderDate) AS ANO,
    COUNT(OrderID)  AS 'TOTAL PEDIDOS',
    FORMAT(SUM(OrderTotal), 'C', 'pt-BR') AS 'TOTAL VENDIDO',
    FORMAT(AVG(OrderTotal), 'C', 'pt-BR') AS 'MÉDIA'
FROM Sales.[Order]
WHERE YEAR (OrderDate) = 2019
GROUP BY YEAR(OrderDate), MONTH(OrderDate)
ORDER BY ANO DESC, MES
