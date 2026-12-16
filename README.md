# E-commerce Sales & Order Fulfillment Analysis

## Project Overview

This project explores a fictional e-commerce business using SQL Server and Power BI. The goal is to analyze sales performance, product profitability, customer behavior, and order fulfillment efficiency, and to turn raw transactional data into actionable business insights.

The project covers the full analytical workflow: relational database preparation, SQL-based data analysis, data modeling, DAX measures, and interactive dashboard development.

## Business Objectives

- Analyze revenue and order trends over time.
- Identify the best-performing product categories and products.
- Evaluate product profitability and profit margins.
- Understand customer segments, purchasing behavior, and customer value.
- Measure delivery performance and identify potential fulfillment issues.
- Present key findings through interactive Power BI dashboards.

## Tools & Technologies

- **SQL Server 2025 Express** – relational database.
- **SQL Server Management Studio (SSMS)** – database management and SQL analysis.
- **SQL** – data exploration, aggregations, joins, CTEs, conditional logic, and data quality checks.
- **Power BI Desktop** – data modeling and interactive dashboards.
- **DAX** – calculated measures and business KPIs.
- **Power Query** – data connection and preparation.

## Database Structure

The project uses four main relational tables:

| Table | Description |
|---|---|
| Customers | Customer information, segment, city, and region |
| Products | Product names, categories, list prices, and unit costs |
| Orders | Order dates, status, sales channel, shipping method, and delivery dates |
| OrderItems | Products, quantities, selling prices, and discounts within orders |

The Power BI model connects these tables through customer, product, and order identifiers. A separate Calendar table supports time-based analysis.

## Key Metrics

### Sales Performance
- Total Revenue
- Total Orders
- Average Order Value (AOV)
- Monthly Revenue

### Product Performance
- Total Profit
- Profit Margin
- Quantity Sold
- Average Unit Price
- Revenue and Profit by Category
- Top 10 Products by Revenue and Profit

### Customer Analysis
- Total Customers
- Repeat Customers
- Average Orders per Customer
- Revenue by Customer Segment
- Customer Distribution by Segment
- Revenue by Region
- Top 10 Customers by Revenue

### Order Fulfillment
- Delivered Orders
- On-Time Delivery Rate
- Average Delivery Days
- Late Deliveries by Shipping Method
- Monthly On-Time Delivery Rate

## Dashboard Pages

### 1. Sales Overview
Provides a high-level view of business performance, including revenue, order volume, average order value, monthly revenue trends, top products, and revenue by category.

### 2. Product & Category Analysis
Focuses on product performance and profitability. It compares revenue, profit, profit margin, and sales volume across product categories and individual products.

### 3. Customer Analysis
Explores customer segments, customer distribution, revenue by region, repeat purchasing behavior, and the highest-revenue customers.

### 4. Order Fulfillment Analysis
Evaluates delivery performance through on-time delivery rate, average delivery duration, late deliveries by shipping method, and monthly delivery trends.

## Key Findings

- Total revenue reached approximately 306.84K across 1,200 orders.
- Electronics and Home & Kitchen were the leading categories by revenue.
- Total profit was approximately 164.76K, with an overall profit margin of 53.69%.
- Consumer customers represented 68% of the customer base.
- 126 out of 150 customers were repeat customers.
- The on-time delivery rate was 82.32% among delivered orders.
- Standard shipping accounted for the highest number of late deliveries.

## Data & Limitations

The dataset is synthetic and was created for analytical and portfolio purposes. It does not represent actual company performance or real customer transactions.

The findings demonstrate analytical methods and business reporting skills, but should not be treated as evidence of real-world market performance.

## Project Goal

This project demonstrates practical skills in SQL querying, relational data modeling, data quality analysis, DAX calculations, and business intelligence reporting using Power BI.
