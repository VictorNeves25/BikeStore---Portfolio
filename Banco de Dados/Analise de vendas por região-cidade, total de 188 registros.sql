SELECT
	SC.StateOrRegion AS 'Estado/Região',
	SC.City AS 'Cidade',
	FORMAT (COUNT (SO.OrderID), 'N2') AS 'TOTAL VENDAS',
	FORMAT (SUM (SO.OrderTotal), 'N2') AS 'VL TOTAL VENDAS'	
FROM Sales.Customer AS SC
INNER JOIN Sales.[Order] SO ON SO.CustomerID = SC.CustomerID
WHERE YEAR (SO.OrderDate) = 2019
GROUP BY SC.StateOrRegion, SC.City
ORDER BY SUM (SO.OrderTotal) DESC
