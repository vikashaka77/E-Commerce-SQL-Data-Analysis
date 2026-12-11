# E-Commerce Data Analysis Using SQL

A portfolio project exploring an e-commerce sample database through **52 business questions** solved with **MySQL 8.0+**. The analysis covers revenue, orders, customers, products, categories, customer behavior, time trends, and operational performance.

## Project overview

The goal of this project is to practice translating business questions into SQL queries and interpreting the resulting data. The project includes the original business-question PDF, a MySQL-ready dataset script, 52 revised SQL solutions, and a separate summary of dataset findings.


 Tools and technologies

- MySQL 
- MySQL Workbench
- SQL: joins, aggregations, subqueries, CTEs, window functions, date functions, conditional aggregation

## Dataset

The database is named `E_Commerce_Project` and contains four related tables:

| Table | Purpose | Key columns |
|---|---|---|
| `customers` | Customer profile and signup details | `customer_id`, `customer_name`, `city`, `gender`, `signup_date` |
| `products` | Product catalog and category | `product_id`, `product_name`, `category`, `unit_price` |
| `orders` | Order dates and order status | `order_id`, `customer_id`, `order_date`, `order_status` |
| `order_items` | Products, quantities, and transaction prices per order | `order_item_id`, `order_id`, `product_id`, `quantity`, `unit_price` |

Dataset size:

- 90 customers
- 38 products
- 2,000 orders
- 4,967 order-item rows
- Order dates from 2025-01-01 to 2026-07-25

## Business questions covered

The 52 questions are grouped into these analysis areas:

1. **Basic sales analysis:** total revenue, order/customer/product counts, average order value, best-selling products, category and city sales.
2. **Customer and product analysis:** repeat buyers, inactive customers, product/category performance, order values, and customer rankings.
3. **Ranking and time-series analysis:** window functions, running revenue, previous/next orders, order gaps, month-over-month growth, and product contribution.
4. **Customer lifecycle and advanced analysis:** customer lifetime value (CLV), repeat purchase rate, monthly active customers, product affinity, category growth, churn-risk indicators, and RFM analysis.
5. **Sales trends and business performance:** daily sales, top products/customers, gender-based revenue, cancellation/delivery analysis, acquisition trends, and category revenue contribution.

## Repository structure

```text
E-Commerce-SQL-Data-Analysis/
│
├── Dataset/
│   └── ecommerce_dataset_mysql.sql
│
├── Business_Questions/
│   └── E-Commerce_Business_Questions.pdf
│
├── SQL_Queries/
│   ├── All_52_Queries.sql
│   ├── 01_Basic_Sales_Analysis.sql
│   ├── 02_Customer_and_Product_Analysis.sql
│   ├── 03_Ranking_and_Time_Series.sql
│   ├── 04_Customer_Lifecycle_and_Advanced_Analysis.sql
│   └── 05_Sales_Trends_and_Business_Performance.sql
│
├
│
├
└── README.md

## Important calculation rules

To keep the analysis consistent:

- **Revenue and sales performance:** only orders with `order_status = 'Delivered'` are included.
- **Units sold and product-purchase analysis:** only delivered orders are counted.
- **Customer purchase frequency, CLV, RFM, and repeat purchase analysis:** only delivered orders are counted.
- **Total order count and cancellation rate:** all order statuses are included.
- **Customers who never placed an order:** checked against all rows in `orders`, regardless of status.
- **90-day inactivity reference date:** the maximum `order_date` in the dataset is used instead of a hardcoded date. This keeps the analysis reproducible.
- **Churn:** the project uses a 90-day inactivity-based churn proxy. This is an analytical assumption, not a universal definition of churn.
- **New vs returning:** Question 33 classifies customers with exactly one delivered order as one-time customers and customers with more than one delivered order as repeat customers. Question 51 uses the first delivered purchase month for acquisition.
- **Monthly active customers:** counts unique customers with a delivered order in each month; it is not a cohort-retention calculation.

## SQL concepts demonstrated

- `SELECT`, `WHERE`, `ORDER BY`, `DISTINCT`, `LIMIT`
- Aggregate functions: `SUM()`, `COUNT()`, `AVG()`, `MIN()`, `MAX()`
- `GROUP BY` and `HAVING`
- `INNER JOIN` and `LEFT JOIN`
- `CASE` expressions and conditional aggregation
- Subqueries and Common Table Expressions (CTEs)
- Window functions: `ROW_NUMBER()`, `RANK()`, `DENSE_RANK()`, `LAG()`, `LEAD()`, `NTILE()`
- Running totals and percentage contribution
- Date functions: `DATE_FORMAT()`, `DATE_SUB()`, `DATE_ADD()`, `DATEDIFF()`

## Selected findings

A summary of the dataset analysis is available in [`Business_Insights.md`](Business_Insights.md). A few headline findings:

- Delivered-order revenue: **₹3,22,80,641.00**
- Average delivered order value: **₹19,575.89**
- Highest-revenue category: **Electronics** (63.43% of delivered revenue)
- Highest-revenue product: **Smartphone X12**
- Highest-volume product: **Badminton Racket**
- Top city by delivered revenue: **Delhi**
- Highest-revenue month: **July 2026**



## Learning outcomes

Through this project, I practiced:

- Breaking business questions into smaller SQL steps.
- Joining related tables to combine customer, order, and product information.
- Aggregating sales and customer metrics.
- Using CTEs and window functions for advanced analysis.
- Comparing performance over time.
- Translating query results into business-oriented observations.

---

If you find an issue or have a suggestion for improving a query, feel free to open an issue or share feedback.
