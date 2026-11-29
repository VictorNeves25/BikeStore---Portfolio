SELECT 'Brand' AS Tabela, COUNT(*) AS Qtd_Registros FROM Production.Brand
UNION ALL
SELECT 'Category', COUNT(*) FROM Production.Category
UNION ALL
SELECT 'Product', COUNT(*) FROM Production.Product
UNION ALL
SELECT 'Stock', COUNT(*) FROM Production.Stock
UNION ALL
SELECT 'Customer', COUNT(*) FROM Sales.Customer
UNION ALL
SELECT 'Employee', COUNT(*) FROM Sales.Employee
UNION ALL
SELECT 'Order', COUNT(*) FROM Sales.[Order]
UNION ALL
SELECT 'OrderItem', COUNT(*) FROM Sales.OrderItem
UNION ALL
SELECT 'Store', COUNT(*) FROM Sales.Store;