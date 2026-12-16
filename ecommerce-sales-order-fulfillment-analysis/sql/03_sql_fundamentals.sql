USE EcommerceAnalytics
GO

-- Top 10 most expensive products
SELECT TOP (10)
    ProductID,
    ProductName,
    ListPrice
FROM dbo.Products
ORDER BY ListPrice DESC;

-- Active Products
SELECT 
    ProductID,
    ProductName,
    Category,
    ListPrice    
FROM dbo.Products
WHERE IsActive = 1;

-- Inactive Products
SELECT
    ProductID,
    ProductName,
    Category,
    ListPrice    
FROM dbo.Products
WHERE IsActive = 0;

-- Max Price
SELECT
    MAX(ListPrice) AS HighestPrice
FROM dbo.Products;

-- Min Price
SELECT MIN(ListPrice) AS LowestPrice
FROM dbo.Products;

-- Active Premium Products (Price > 80)
SELECT
    ProductID,
    ProductName,
    Category,
    ListPrice
FROM dbo.Products
WHERE IsActive = 1
AND ListPrice > 80;

-- Which active products belong to the Home & Kitchen and Sports & Outdoors categories?
SELECT
    ProductID,
    ProductName,
    Category,
    ListPrice
FROM dbo.Products
WHERE IsActive = 1
AND Category IN ('Home & Kitchen' , 'Sports & Outdoors');

-- Unique Product Categories
SELECT DISTINCT
    Category
FROM dbo.Products;

-- Products within price range - Which products have a selling price between 50 and 100?
SELECT
    ProductID,
    ProductName,
    Category,
    ListPrice
FROM dbo.Products
WHERE ListPrice BETWEEN 50 AND 100;

-- Which products have the word "Monitor" in their name?
SELECT
    ProductID,
    ProductName,
    Category,
    ListPrice
FROM dbo.Products
WHERE ProductName LIKE '%Monitor%';

-- Which active products belong to the Electronics category OR have a selling price above 120?
SELECT
    ProductId,
    ProductName,
    Category,
    ListPrice
FROM dbo.Products
WHERE IsActive = 1
AND (Category = 'Electronics' OR ListPrice > 120);