
SELECT COUNT(*) AS TotalOrders
FROM sales_data;

SELECT SUM(TotalPrice) AS TotalRevenue
FROM sales_data;

SELECT AVG(TotalPrice) AS AverageOrderValue
FROM sales_data;

SELECT *
FROM sales_data
WHERE TotalPrice > 1000;

SELECT OrderID, Product, TotalPrice
FROM sales_data
ORDER BY TotalPrice DESC;

SELECT Product,
       SUM(TotalPrice) AS TotalSales
FROM sales_data
GROUP BY Product
ORDER BY TotalSales DESC;

SELECT PaymentMethod,
       COUNT(*) AS TotalOrders
FROM sales_data
GROUP BY PaymentMethod;

SELECT PaymentMethod,
       SUM(TotalPrice) AS Revenue
FROM sales_data
GROUP BY PaymentMethod
ORDER BY Revenue DESC;

SELECT OrderStatus,
       COUNT(*) AS Orders
FROM sales_data
GROUP BY OrderStatus;

SELECT ReferralSource,
       SUM(TotalPrice) AS Revenue
FROM sales_data
GROUP BY ReferralSource
ORDER BY Revenue DESC;

SELECT Product,
       AVG(TotalPrice) AS AvgSales
FROM sales_data
GROUP BY Product
ORDER BY AvgSales DESC;

SELECT Product,
       SUM(TotalPrice) AS TotalSales
FROM sales_data
GROUP BY Product
HAVING SUM(TotalPrice) > 100000;