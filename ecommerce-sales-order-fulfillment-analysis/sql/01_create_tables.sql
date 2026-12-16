/*
    PROJECT: E-commerce Sales & Order Fulfillment Analysis
    FILE: 01_create_tables.sql

    Purpose:
      Creates the EcommerceAnalytics database (if needed) and its four tables.

    Tables:
      dbo.Customers
      dbo.Products
      dbo.Orders
      dbo.OrderItems

    Safe to run on an existing project database:
      Existing tables are not dropped or overwritten.
*/
IF DB_ID(N'EcommerceAnalytics') IS NULL
BEGIN
    CREATE DATABASE EcommerceAnalytics;
END;
GO

USE EcommerceAnalytics;
GO

/* 1. CUSTOMERS */
IF OBJECT_ID(N'dbo.Customers', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Customers
    (
        CustomerID INT IDENTITY(1,1) NOT NULL
            CONSTRAINT PK_Customers PRIMARY KEY,
        FirstName NVARCHAR(50) NOT NULL,
        LastName NVARCHAR(50) NOT NULL,
        Email NVARCHAR(255) NOT NULL
            CONSTRAINT UQ_Customers_Email UNIQUE,
        City NVARCHAR(100) NULL,
        Region NVARCHAR(100) NULL,
        Country NVARCHAR(100) NULL,
        CustomerSegment NVARCHAR(30) NULL,
        RegistrationDate DATE NOT NULL
    );
END;
GO

/* 2. PRODUCTS */
IF OBJECT_ID(N'dbo.Products', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Products
    (
        ProductID INT IDENTITY(1,1) NOT NULL
            CONSTRAINT PK_Products PRIMARY KEY,
        ProductName NVARCHAR(150) NOT NULL,
        Category NVARCHAR(100) NOT NULL,
        Subcategory NVARCHAR(100) NULL,
        UnitCost DECIMAL(10,2) NOT NULL,
        ListPrice DECIMAL(10,2) NOT NULL,
        IsActive BIT NOT NULL
            CONSTRAINT DF_Products_IsActive DEFAULT (1),
        CONSTRAINT CK_Products_UnitCost CHECK (UnitCost >= 0),
        CONSTRAINT CK_Products_ListPrice CHECK (ListPrice >= 0)
    );
END;
GO

/* 3. ORDERS */
IF OBJECT_ID(N'dbo.Orders', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Orders
    (
        OrderID INT IDENTITY(1,1) NOT NULL
            CONSTRAINT PK_Orders PRIMARY KEY,
        CustomerID INT NOT NULL,
        OrderDate DATETIME2(0) NOT NULL,
        PromisedDeliveryDate DATE NOT NULL,
        ActualDeliveryDate DATE NULL,
        OrderStatus NVARCHAR(30) NOT NULL,
        SalesChannel NVARCHAR(30) NULL,
        ShippingMethod NVARCHAR(50) NULL,
        ShippingCost DECIMAL(10,2) NULL,
        CONSTRAINT FK_Orders_Customers
            FOREIGN KEY (CustomerID)
            REFERENCES dbo.Customers(CustomerID),
        CONSTRAINT CK_Orders_Status
            CHECK (OrderStatus IN (N'Delivered', N'Shipped', N'Processing', N'Cancelled')),
        CONSTRAINT CK_Orders_ShippingCost
            CHECK (ShippingCost IS NULL OR ShippingCost >= 0)
    );
END;
GO

/* 4. ORDER ITEMS */
IF OBJECT_ID(N'dbo.OrderItems', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.OrderItems
    (
        OrderItemID INT IDENTITY(1,1) NOT NULL
            CONSTRAINT PK_OrderItems PRIMARY KEY,
        OrderID INT NOT NULL,
        ProductID INT NOT NULL,
        Quantity INT NOT NULL,
        UnitPrice DECIMAL(10,2) NOT NULL,
        DiscountPct DECIMAL(5,2) NOT NULL
            CONSTRAINT DF_OrderItems_DiscountPct DEFAULT (0),
        CONSTRAINT FK_OrderItems_Orders
            FOREIGN KEY (OrderID)
            REFERENCES dbo.Orders(OrderID),
        CONSTRAINT FK_OrderItems_Products
            FOREIGN KEY (ProductID)
            REFERENCES dbo.Products(ProductID),
        CONSTRAINT CK_OrderItems_Quantity
            CHECK (Quantity > 0),
        CONSTRAINT CK_OrderItems_UnitPrice
            CHECK (UnitPrice >= 0),
        CONSTRAINT CK_OrderItems_DiscountPct
            CHECK (DiscountPct BETWEEN 0 AND 100)
    );
END;
GO

/* 5. STRUCTURE CHECK */
SELECT
    TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_SCHEMA = 'dbo'
  AND TABLE_TYPE = 'BASE TABLE'
  AND TABLE_NAME IN ('Customers', 'Products', 'Orders', 'OrderItems')
ORDER BY TABLE_NAME;
GO
