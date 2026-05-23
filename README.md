# E-Commerce Analytics SQL Project

## Overview
This project is a SQL-based **E-Commerce Analytics System** designed to simulate how online retail businesses can store transactional data and perform business analysis using SQL queries.

The database models users, products, categories, orders, and purchased items, then applies analytical queries to extract insights related to sales, revenue, customer behavior, inventory, and product performance.

Although the project uses a relatively small sample dataset for demonstration purposes, the SQL logic and analytical workflows are designed to be scalable to larger real-world datasets.

---

## Objectives

The main goals of this project are:

- Design a normalized relational database schema for an e-commerce platform
- Implement table relationships using foreign keys
- Populate sample transactional data
- Perform business analysis using SQL queries
- Practice analytical SQL concepts such as:
  - Aggregations
  - Joins
  - Grouping
  - Sorting
  - CTEs (Common Table Expressions)
  - Window Functions
  - Date Functions
  - Ranking Functions

---

## Database Schema

The project contains the following tables:

### Users
Stores customer information.

Fields include:
- User ID
- Name
- Email
- Phone
- Gender
- Age
- Location
- Account creation timestamp

---

### Category
Stores product categories.

Examples:
- Electronics
- Clothing
- Books
- Home Appliances

---

### Products
Stores product details:

- Product name
- Brand
- Price
- Stock quantity
- Rating
- Category relationship

---

### Orders
Stores order-level information:

- Order amount
- Status
- Payment method
- Shipping address
- Order timestamp

---

### Order_Item
Stores item-level purchase details:

- Product purchased
- Quantity
- Price per unit
- Total item price

Acts as a bridge table between:

Orders ↔ Products

---

## Entity Relationship Flow

```text
Users
   |
   | 1:M
   |
Orders
   |
   | 1:M
   |
Order_Item
   |
   | M:1
   |
Products
   |
   | M:1
   |
Category
```

---

# SQL Features Implemented

## 1. Aggregation Functions
Used for:

- Total Revenue
- Average Order Value
- Monthly Revenue
- Total Orders
- Revenue by Category

Functions used:

```sql
SUM()
AVG()
COUNT()
ROUND()
```

---

## 2. JOIN Operations

Multiple joins were implemented to connect normalized tables:

```sql
INNER JOIN
```

Used for:

- Customer purchase history
- Product sales analysis
- Revenue by category
- Customer spending patterns

---

## 3. GROUP BY + HAVING

Used to identify:

- Repeat customers
- Best-selling products
- Order status counts
- Payment method performance

---

## 4. Sorting & Limiting

Implemented:

```sql
ORDER BY
LIMIT
```

Examples:

- Most expensive products
- Top spending customers
- Best-selling products

---

## 5. Date Analysis

Implemented:

```sql
DATE_TRUNC()
```

Used for:

- Monthly sales trends
- First purchase month analysis

---

## 6. Common Table Expressions (CTE)

Implemented using:

```sql
WITH
```

Example:

Finding each customer's first purchase month.

---

## 7. Window Functions

Implemented ranking using:

```sql
ROW_NUMBER()
OVER(PARTITION BY ...)
```

Used for:

- Ranking orders for each customer

---

# Analytical Queries Performed

The project answers business questions such as:

### Sales Analytics
- Total revenue generated
- Average order value
- Monthly sales trend
- Revenue by payment method

### Customer Analytics
- Top customers by spending
- Repeat customers
- First purchase month
- Order rankings

### Product Analytics
- Best-selling products
- Highest priced products
- Low stock products
- Average rating by category

### Operational Analytics
- Order status distribution
- Category-wise revenue

---

# Sample Insights Generated

Examples of insights obtainable from the queries:

- Which category generates the most revenue?
- Which products need inventory replenishment?
- Who are the highest spending customers?
- Which payment methods contribute most revenue?
- Which customers repeatedly purchase products?
- How do monthly sales vary?

---

# Technologies Used

- PostgreSQL
- SQL
- pgAdmin 
- CSV export for outputs/results

---

# Project Structure

```text
Ecommerce-SQL-Analytics/
│
├── schema.sql
├── sample_data.sql
├── analytic_queries.sql
├── outputs/
│      ├── revenue_analysis.csv
│      ├── customer_analysis.csv
│      └── product_analysis.csv
│
└── README.md
```

---

# How To Run

### Step 1:
Execute schema file

Create Database .
Create all tables and constraints.

### Step 3:
Insert sample data

Populate:

- Users
- Categories
- Products
- Orders
- Order Items

### Step 4:
Run analytical queries

Execute queries from:

```text
analytic_queries.sql
```

### Step 5:
Export results

Current outputs can be exported as:

```text
CSV files
```

---

# Limitations

Current project limitations:

- Small sample dataset
- Limited historical transaction records
- No dashboard visualization
- Outputs stored only as CSV exports
- No automated reporting pipeline

These limitations affect the depth of generated business insights but not the SQL implementation itself.

---

# Future Improvements

Potential enhancements:

### Larger Dataset
Use thousands of records to generate stronger business insights.

### Dashboard Integration
Connect with:

- Power BI
- Tableau
- Excel dashboards

### Automation
Automate reports using Python + SQL.

### Advanced SQL Analytics
Add:

- Cohort Analysis
- Customer Segmentation
- Retention Analysis
- Lifetime Value (LTV)
- RFM Analysis

### Stored Procedures & Triggers
Implement database automation.

### Index Optimization
Improve query performance for large datasets.

### Output Improvements
Move beyond CSV exports toward:

- Interactive dashboards
- BI reports
- API responses
- Web visualizations

---

# Learning Outcomes

Through this project, concepts practiced include:

✔ Database normalization  
✔ Schema design  
✔ Foreign keys & relationships  
✔ Analytical SQL queries  
✔ Joins  
✔ Aggregations  
✔ CTEs  
✔ Window functions  
✔ Date analysis  
✔ Business reporting using SQL  

---

## Conclusion

This project demonstrates how SQL can be used not only for storing transactional data but also for generating business insights from an e-commerce environment. The emphasis is on **database design, query writing, and analytical thinking**, making it a useful practice project for SQL and data analytics learning.
