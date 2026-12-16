USE EcommerceAnalytics;
Go

-- 1. How many customers belong to each customer segment?
SELECT
	count(c.CustomerID) AS TotalCustomers,
	c.CustomerSegment
FROM dbo.Customers AS c
GROUP By c.CustomerSegment
ORDER BY TotalCustomers DESC;

-- 2. Which customers generate the highest revenue?
SELECT TOP(10)
	c.CustomerID,
	c.FirstName,
	c.LastName,
	SUM (oi.Quantity * oi.UnitPrice * (1 - oi.DiscountPct /100)) AS TotalRevenueByClient
FROM dbo.Customers AS c
INNER JOIN dbo.Orders AS o
ON c.CustomerID = o.CustomerID
INNER JOIN dbo.OrderItems AS oi
ON oi.OrderID = o.OrderID
WHERE o.OrderStatus <> 'Cancelled'
GROUP BY c.CustomerID, c.FirstName, c.LastName
ORDER BY TotalRevenueByClient DESC;

-- 3. Which customers place the highest number of orders?
SELECT TOP(10)
	c.CustomerID,
	c.FirstName,
	c.LastName,
	count(o.OrderID) AS TotalCustomerOrders
FROM dbo.Customers AS c
INNER JOIN Orders AS o
ON c.CustomerID = o.CustomerID
WHERE o.OrderStatus <> 'Cancelled'
GROUP BY 
	c.CustomerID,
	c.FirstName,
	c.LastName
ORDER BY TotalCustomerOrders DESC; 

-- 4. Which customer segment has the highest average order value?
SELECT
	c.CustomerSegment,
	SUM(oi.Quantity * oi.UnitPrice * (1 - oi.DiscountPct /100.0))/ COUNT(DISTINCT o.OrderID) AS AverageOrderValue
FROM dbo.Customers AS c
INNER JOIN Orders AS o
ON c.CustomerID = o.CustomerID
INNER JOIN dbo.OrderItems AS oi
ON o.OrderID = oi.OrderID
WHERE o.OrderStatus <> 'Cancelled'
GROUP BY c.CustomerSegment
ORDER BY AverageOrderValue DESC;

-- 5.Which customers have placed more than one order?
SELECT
	c.CustomerID,
	c.FirstName,
	c.LastName,
	COUNT(o.OrderID) AS TotalCustomerOrders
FROM dbo.Customers AS c
INNER JOIN dbo.Orders AS o
ON c.CustomerID = o.CustomerID
WHERE	o.OrderStatus <> 'Cancelled'
GROUP BY c.CustomerID, c.FirstName, c.LastName
HAVING COUNT(o.OrderID) > 1
ORDER BY TotalCustomerOrders DESC;

-- 6. How can we segment customers based on their total revenue?
;WITH CustomerRevenue AS
(
    -- Calculate total revenue for each customer

    SELECT
        c.CustomerID,
        c.FirstName,
        c.LastName,

        SUM(
            oi.Quantity * oi.UnitPrice *
            (1 - oi.DiscountPct / 100.0)
        ) AS TotalRevenueByClient

    FROM dbo.Customers AS c

    INNER JOIN dbo.Orders AS o
        ON c.CustomerID = o.CustomerID

    INNER JOIN dbo.OrderItems AS oi
        ON o.OrderID = oi.OrderID

    WHERE o.OrderStatus <> 'Cancelled'

    GROUP BY
        c.CustomerID,
        c.FirstName,
        c.LastName
)

-- Assign customer value segments

SELECT
    CustomerID,
    FirstName,
    LastName,
    TotalRevenueByClient,

    CASE
        WHEN TotalRevenueByClient >= 3000 THEN 'High Value'
        WHEN TotalRevenueByClient >= 1500 THEN 'Medium Value'
        ELSE 'Low Value'
    END AS CustomerValueSegment

FROM CustomerRevenue

ORDER BY TotalRevenueByClient DESC;