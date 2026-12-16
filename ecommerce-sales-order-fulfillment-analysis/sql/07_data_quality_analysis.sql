-- Data quality analysis

-- 1. Missing Values Analysis - How many customers have a missing City value?
SELECT
    COUNT(*) AS CustomersWithMissingCity
FROM dbo.Customers
WHERE City IS NULL;

-- 2. Duplicate Records Analysis
SELECT
    OrderID,
    ProductID,
    Quantity,
    UnitPrice,
    DiscountPct,
    COUNT(*) AS DuplicateCount
FROM dbo.OrderItems
GROUP BY
    OrderID,
    ProductID,
    Quantity,
    UnitPrice,
    DiscountPct
HAVING COUNT(*) > 1
ORDER BY DuplicateCount DESC;
-- 3. Invalid Values Detection
SELECT
    'Products - Negative UnitCost',
    COUNT(*)
FROM dbo.Products
WHERE UnitCost < 0

UNION ALL

SELECT
    'Products - Negative ListPrice',
    COUNT(*)
FROM dbo.Products
WHERE ListPrice < 0

UNION ALL

SELECT
    'Orders - Negative ShippingCost',
    COUNT(*)
FROM dbo.Orders
WHERE ShippingCost < 0;
-- 4. Date Consistency Checks
SELECT
    OrderID,
    OrderDate,
    PromisedDeliveryDate,
    ActualDeliveryDate,

    CASE
        WHEN PromisedDeliveryDate < CAST(OrderDate AS DATE)
            THEN 'Promised date before order date'

        WHEN ActualDeliveryDate < CAST(OrderDate AS DATE)
            THEN 'Actual delivery before order date'
    END AS DataQualityIssue

FROM dbo.Orders

WHERE
    PromisedDeliveryDate < CAST(OrderDate AS DATE)
    OR ActualDeliveryDate < CAST(OrderDate AS DATE)

ORDER BY OrderID;

-- 5. Order Data Consistency

SELECT
    OrderID,
    OrderStatus,
    ActualDeliveryDate,

    CASE
        WHEN OrderStatus = 'Delivered'
             AND ActualDeliveryDate IS NULL
            THEN 'Delivered order without delivery date'

        WHEN OrderStatus <> 'Delivered'
             AND ActualDeliveryDate IS NOT NULL
            THEN 'Non-delivered order with delivery date'
    END AS DataQualityIssue

FROM dbo.Orders

WHERE
    (OrderStatus = 'Delivered' AND ActualDeliveryDate IS NULL)
    OR
    (OrderStatus <> 'Delivered' AND ActualDeliveryDate IS NOT NULL)

ORDER BY OrderID;

-- 6. Data Quality Summary

;WITH DuplicateOrderItemGroups AS
(
    SELECT
        OrderID,
        ProductID,
        Quantity,
        UnitPrice,
        DiscountPct
    FROM dbo.OrderItems
    GROUP BY
        OrderID,
        ProductID,
        Quantity,
        UnitPrice,
        DiscountPct
    HAVING COUNT(*) > 1
)

SELECT
    'Missing Customer City' AS QualityCheck,
    COUNT(*) AS IssueCount
FROM dbo.Customers
WHERE City IS NULL

UNION ALL

SELECT
    'Missing Customer Region',
    COUNT(*)
FROM dbo.Customers
WHERE Region IS NULL

UNION ALL

SELECT
    'Missing Customer Country',
    COUNT(*)
FROM dbo.Customers
WHERE Country IS NULL

UNION ALL

SELECT
    'Missing Customer Segment',
    COUNT(*)
FROM dbo.Customers
WHERE CustomerSegment IS NULL

UNION ALL

SELECT
    'Duplicate OrderItem Groups',
    COUNT(*)
FROM DuplicateOrderItemGroups

UNION ALL

SELECT
    'Invalid Quantity',
    COUNT(*)
FROM dbo.OrderItems
WHERE Quantity <= 0

UNION ALL

SELECT
    'Invalid UnitPrice',
    COUNT(*)
FROM dbo.OrderItems
WHERE UnitPrice < 0

UNION ALL

SELECT
    'Invalid Discount',
    COUNT(*)
FROM dbo.OrderItems
WHERE DiscountPct < 0 OR DiscountPct > 100

UNION ALL

SELECT
    'Promised Date Before Order Date',
    COUNT(*)
FROM dbo.Orders
WHERE PromisedDeliveryDate < CAST(OrderDate AS DATE)

UNION ALL

SELECT
    'Actual Delivery Before Order Date',
    COUNT(*)
FROM dbo.Orders
WHERE ActualDeliveryDate < CAST(OrderDate AS DATE)

UNION ALL

SELECT
    'Delivered Without Actual Delivery Date',
    COUNT(*)
FROM dbo.Orders
WHERE OrderStatus = 'Delivered'
  AND ActualDeliveryDate IS NULL

UNION ALL

SELECT
    'Non-Delivered With Actual Delivery Date',
    COUNT(*)
FROM dbo.Orders
WHERE OrderStatus <> 'Delivered'
  AND ActualDeliveryDate IS NOT NULL

ORDER BY IssueCount DESC;