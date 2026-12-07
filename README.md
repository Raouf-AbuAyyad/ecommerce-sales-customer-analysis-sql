# E-commerce Sales & Customer Analysis Using SQL

## Project Overview

This project analyzes sales performance, product performance, and customer behavior for a sample e-commerce store using SQL. It uses four related tables to calculate sales KPIs, identify top-performing products and customers, track monthly revenue changes, and examine customer order activity.

The project demonstrates practical SQL skills through joins, aggregations, common table expressions (CTEs), and window functions.

> **Dataset note:** The data is synthetic and intended for educational and portfolio use. It does not represent real customers or business transactions.

## Business Questions

The analysis addresses six business questions:

1. What are the store's total completed orders, revenue, and quantity of items sold?
2. Which products generate the highest revenue and sales volume?
3. Who are the highest-spending customers, and how many completed orders has each placed?
4. How does monthly revenue change over time?
5. Who is the top-spending customer in each city?
6. What is the latest completed order for each customer?

## Dataset

The sample dataset contains four relational tables:

| Table | Description | Records |
|---|---|---:|
| `Customers` | Customer names, cities, and signup dates | 6 |
| `Products` | Product names, categories, selling prices, and costs | 7 |
| `Orders` | Order dates, customer references, and statuses | 14 |
| `Order_Items` | Products, quantities, and discounts within each order | 24 |

## Tools and SQL Skills

- **SQL dialect:** GoogleSQL (BigQuery Standard SQL)
- `SELECT`, `WHERE`, `ORDER BY`, and `GROUP BY`
- `INNER JOIN` across related tables
- Aggregations using `SUM` and `COUNT(DISTINCT ...)`
- Revenue calculations that account for discounts
- Common Table Expressions (CTEs)
- Window functions: `RANK()`, `ROW_NUMBER()`, and `LAG()`
- Monthly time-series analysis using `DATE_TRUNC()`
- `QUALIFY` and `SAFE_DIVIDE()`

## Analysis and Key Findings

### 1. Overall Sales Performance

| Metric | Result |
|---|---:|
| Completed orders | 10 |
| Revenue after discounts | 3,334.25 |
| Items sold | 28 |

### 2. Product Performance

| Product | Category | Quantity Sold | Revenue |
|---|---|---:|---:|
| Laptop | Electronics | 3 | 1,852.50 |
| Monitor | Electronics | 4 | 675.00 |
| Chair | Furniture | 3 | 243.00 |
| USB-C Hub | Accessories | 4 | 171.00 |
| Keyboard | Accessories | 5 | 166.25 |
| Mouse | Accessories | 8 | 118.50 |
| Desk | Furniture | 1 | 108.00 |

Laptop generated the highest revenue, while Mouse had the highest quantity sold.

### 3. Customer Analysis

Noor Sami (Irbid) was the highest-spending customer, with total spending of **942.50** across two completed orders. Sara Khalil had the highest number of completed orders, with three, but spent **347.50**. This illustrates that order frequency and total customer spending are different measures.

### 4. Monthly Revenue Trend

| Month | Revenue | Previous Month | Revenue Change | Change % |
|---|---:|---:|---:|---:|
| January 2025 | 694.00 | — | — | — |
| February 2025 | 571.50 | 694.00 | -122.50 | -17.65% |
| March 2025 | 1,049.00 | 571.50 | 477.50 | 83.55% |
| April 2025 | 1,019.75 | 1,049.00 | -29.25 | -2.79% |

March 2025 had the strongest month-over-month increase in revenue, rising by **83.55%** compared with February.

### 5. Top-Spending Customer in Each City

| Customer | City | Total Spending |
|---|---|---:|
| Lina Haddad | Amman | 747.00 |
| Yazan Saleh | Aqaba | 382.50 |
| Noor Sami | Irbid | 942.50 |
| Omar Nasser | Zarqa | 189.00 |

### 6. Latest Completed Order per Customer

The analysis identifies one latest completed order for each customer who has at least one completed order. Customers without a completed order would not appear in this result.

## Revenue Definition and Scope

Revenue is calculated at the order-item level using:

```sql
quantity * unit_price * (1 - discount)
```

Only orders with `status = 'completed'` are included in the six core sales analyses. The project measures revenue after discounts, not profit. Although `unit_cost` is present in the Products table, profit and margin calculations are outside the scope of this version.

## Repository Files

```text
.
├── README.md
└── ecommerce_sales_customer_analysis.sql
```

## How to Run

1. Open the Google BigQuery SQL editor.
2. Create or select a dataset for this project.
3. Run the setup section at the beginning of `ecommerce_sales_customer_analysis.sql` to create and populate the four tables.
4. Run the analytical queries in Part 2 individually to inspect each result.

The script uses unqualified table names. Run it with the intended dataset selected as the default dataset, or update the table references to include your project and dataset identifiers.

## Project Outcome

This project demonstrates the use of SQL to combine relational data, calculate business metrics, analyze customer and product performance, and identify changes in sales trends. It is a practical portfolio exercise relevant to entry-level Data Analyst and Business Intelligence roles.
