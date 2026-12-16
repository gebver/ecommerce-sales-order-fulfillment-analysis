-- PROJECT: E-commerce Sales & Order Fulfillment Analysis
-- SECTION 04: Sales Analysis

USE EcommerceAnalytics;
Go

-- 1. How many orders are there in each order status? 
SELECT
	count(OrderId) AS TotalOrders, OrderStatus
FROM dbo.Orders
GROUP BY OrderStatus;

-- 2. Which sales channels generate the highest number of orders?
SELECT count(OrderId) AS TotalOrders, SalesChannel
FROM dbo.Orders
GROUP BY SalesChannel;

-- 3. Which product categories generate the highest revenue?
SELECT
	Category,
	SUM(
	oi.Quantity * oi.UnitPrice *
	( 1 - oi.DiscountPct/100)
	) AS TotalRevenue
FROM dbo.Products AS P

INNER JOIN dbo.OrderItems AS oi
ON p.ProductID = oi.ProductID

INNER JOIN dbo.Orders AS o
ON oi.OrderID = o.OrderID
WHERE o.OrderStatus <> 'Cancelled'
GROUP BY p.Category
ORDER BY TotalRevenue DESC;

-- 4. What is the average value of a non-cancelled order?
SELECT
    CAST(
        SUM(
            oi.Quantity * oi.UnitPrice *
            (1 - oi.DiscountPct / 100.0)
        )
        / COUNT(DISTINCT o.OrderID)
        AS DECIMAL(12,2)
    ) AS AverageOrderValue

FROM dbo.Orders AS o

INNER JOIN dbo.OrderItems AS oi
    ON o.OrderID = oi.OrderID

WHERE o.OrderStatus <> 'Cancelled';

-- 5. How does monthly revenue change over time?
SELECT 
    Year(o.OrderDate) AS OrderYear,
    Month(o.OrderDate) AS OrderMonth,
    SUM(oi.Quantity * oi.UnitPrice * (1 - oi.DiscountPct/100.0)) AS MonthlyRevenue
FROM dbo.Orders As o
INNER JOIN dbo.OrderItems AS oi
ON o.OrderID = oi.OrderID
WHERE o.OrderStatus <> 'Cancelled'
GROUP BY Year(o.OrderDate), MONTH(o.OrderDate)
ORDER BY OrderYear ASC, OrderMonth ASC;

-- 6. Which products have the highest number of units sold? [top 10]
SELECT TOP(10)
    p.productId,
    p.ProductName,
    p.Category,
    SUM(oi.Quantity) AS TotalUnitSold
FROM dbo.Products AS p
INNER JOIN dbo.OrderItems AS oi
ON p.ProductID = oi.ProductID
INNER JOIN dbo.Orders AS o
ON oi.OrderID = o.OrderID
WHERE   O.OrderStatus <> 'Cancelled'
GROUP BY p.Category, p.ProductName, p.ProductID
ORDER BY TotalUnitSold DESC; 

-- 7. Which product categories generated more than 40,000 in revenue?
SELECT
    p.Category,
    SUM(oi.Quantity * oi.UnitPrice * (1 - oi.DiscountPct/100.0)) AS Revenue
FROM dbo.Products AS p
INNER JOIN dbo.OrderItems AS oi
ON p.ProductID = oi.ProductID
INNER JOIN dbo.Orders AS o
ON o.OrderID = oi.OrderID
WHERE   o.OrderStatus <> 'Cancelled'
GROUP BY p.Category
HAVING  SUM(oi.Quantity * oi.UnitPrice * (1 - oi.DiscountPct/100.0)) > 40000
ORDER BY Revenue DESC;