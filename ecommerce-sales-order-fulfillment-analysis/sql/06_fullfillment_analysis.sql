USE EcommerceAnalytics;
GO

-- 1. How many orders were delivered on time and how many were delayed?
SELECT 
	CASE
		WHEN ActualDeliveryDate <= PromisedDeliveryDate
			THEN 'On Time'
		ELSE 'Late'
	END AS DeliveryStatus,

	COUNT(orderID) AS TotalOrders
FROM dbo.Orders

WHERE OrderStatus = 'Delivered'

GROUP BY 
	CASE
		WHEN ActualDeliveryDate <= PromisedDeliveryDate
			THEN 'On Time'
		ELSE 'Late'
	END
ORDER BY TotalOrders DESC;

-- 2. What percentage of delivered orders arrived on time?
SELECT
    COUNT(*) AS DeliveredOrders,
    SUM(
        CASE
            WHEN ActualDeliveryDate <= PromisedDeliveryDate THEN 1
            ELSE 0
        END
    ) AS OnTimeOrders,
	ROUND(
    SUM(CASE
        WHEN ActualDeliveryDate <= PromisedDeliveryDate THEN 1
        ELSE 0
    END) * 100.0 / COUNT(*),
    2
) AS OnTimeDeliveryRatePct
FROM dbo.Orders
WHERE OrderStatus = 'Delivered';

-- 3. On average, how many days does it take for an order to be delivered, depending on the shipping method?
SELECT
	o.ShippingMethod,
	count(orderID) AS Orders,
	AVG(CAST(DATEDIFF(DAY, o.OrderDate, o.ActualDeliveryDate)
	AS DECIMAL(10,2))) 
	AS averageDeliveryDays
FROM dbo.Orders AS o
WHERE o.OrderStatus = 'Delivered'
GROUP BY ShippingMethod;

-- 4. What percentage of delivered orders were delayed, broken down by shipping method?

SELECT
    o.ShippingMethod,

    COUNT(o.OrderID) AS DeliveredOrders,

    SUM(
        CASE
            WHEN o.ActualDeliveryDate > o.PromisedDeliveryDate
                THEN 1
            ELSE 0
        END
    ) AS LateOrders,

    ROUND(
        SUM(
            CASE
                WHEN o.ActualDeliveryDate > o.PromisedDeliveryDate
                    THEN 1
                ELSE 0
            END
        ) * 100.0 / COUNT(o.OrderID),
        2
    ) AS LateDeliveryRatePct

FROM dbo.Orders AS o

WHERE o.OrderStatus = 'Delivered'

GROUP BY o.ShippingMethod

ORDER BY LateDeliveryRatePct DESC;

-- 5. In which regions are there the most delivery delays?
SELECT
    c.region,
        SUM(
        CASE
            WHEN o.ActualDeliveryDate > o.PromisedDeliveryDate
                THEN 1
            ELSE 0
        END
    ) AS LateOrders
FROM DBO.Orders AS o
INNER JOIN dbo.Customers AS c
ON o.CustomerID = c.CustomerID
WHERE o.OrderStatus = 'Delivered'
GROUP BY c.region
ORDER BY LateOrders DESC;

-- 6.How did delivery timeliness change from month to month?

SELECT 
    YEAR(o.ActualDeliveryDate) AS DeliveryYear,
    MONTH(o.ActualDeliveryDate) AS DeliveryMonth,
    COUNT(o.OrderID) AS TotalOrders,
    SUM(
        CASE
            WHEN o.ActualDeliveryDate <= o.PromisedDeliveryDate
                THEN 1
            ELSE 0
        END
    ) AS OnTimeOrders,
    SUM(
        CASE
            WHEN o.ActualDeliveryDate > o.PromisedDeliveryDate
                THEN 1
            ELSE 0
        END
    ) AS LateOrders,
    ROUND(
        SUM(CASE
            WHEN ActualDeliveryDate <= PromisedDeliveryDate THEN 1
            ELSE 0
        END) * 100.0 / COUNT(OrderID),
        2
    ) AS OnTimeDeliveryRatePct
FROM dbo.Orders AS o

WHERE o.OrderStatus = 'Delivered'

GROUP BY
    YEAR(o.ActualDeliveryDate),
    MONTH(o.ActualDeliveryDate)

ORDER BY
    DeliveryYear,
    DeliveryMonth;