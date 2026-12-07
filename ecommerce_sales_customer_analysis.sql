-- ============================================================
-- E-commerce Sales & Customer Analysis
-- SQL dialect: GoogleSQL (BigQuery Standard SQL)
-- Dataset: Sample / synthetic e-commerce data
-- ============================================================
-- SETUP NOTES:
-- 1. In BigQuery, select or create a dataset before running this script.
-- 2. The table names below are unqualified. They will be created in
--    the selected default dataset. Alternatively, add your project
--    and dataset names to each table reference.
-- 3. Run the SETUP section first, then run the ANALYSIS queries.

-- ============================================================
-- PART 1: CREATE TABLES AND LOAD SAMPLE DATA
-- ============================================================

CREATE OR REPLACE TABLE Customers (
  customer_id INT64,
  customer_name STRING,
  city STRING,
  signup_date DATE
);

INSERT INTO Customers (customer_id, customer_name, city, signup_date)
VALUES
  (1, 'Ahmad Ali', 'Amman', DATE '2024-11-10'),
  (2, 'Sara Khalil', 'Irbid', DATE '2024-12-05'),
  (3, 'Omar Nasser', 'Zarqa', DATE '2025-01-12'),
  (4, 'Lina Haddad', 'Amman', DATE '2025-01-20'),
  (5, 'Yazan Saleh', 'Aqaba', DATE '2025-02-01'),
  (6, 'Noor Sami', 'Irbid', DATE '2025-02-15');

CREATE OR REPLACE TABLE Products (
  product_id INT64,
  product_name STRING,
  category STRING,
  unit_price NUMERIC,
  unit_cost NUMERIC
);

INSERT INTO Products (product_id, product_name, category, unit_price, unit_cost)
VALUES
  (101, 'Laptop', 'Electronics', 650, 520),
  (102, 'Mouse', 'Accessories', 15, 7),
  (103, 'Keyboard', 'Accessories', 35, 18),
  (104, 'Monitor', 'Electronics', 180, 130),
  (105, 'Desk', 'Furniture', 120, 85),
  (106, 'Chair', 'Furniture', 90, 60),
  (107, 'USB-C Hub', 'Accessories', 45, 25);

CREATE OR REPLACE TABLE Orders (
  order_id INT64,
  customer_id INT64,
  order_date DATE,
  status STRING
);

INSERT INTO Orders (order_id, customer_id, order_date, status)
VALUES
  (1001, 1, DATE '2025-01-05', 'completed'),
  (1002, 2, DATE '2025-01-08', 'completed'),
  (1003, 1, DATE '2025-01-15', 'pending'),
  (1004, 3, DATE '2025-02-02', 'completed'),
  (1005, 4, DATE '2025-02-10', 'cancelled'),
  (1006, 5, DATE '2025-02-18', 'completed'),
  (1007, 2, DATE '2025-03-01', 'completed'),
  (1008, 6, DATE '2025-03-04', 'completed'),
  (1009, 3, DATE '2025-03-12', 'pending'),
  (1010, 4, DATE '2025-03-20', 'completed'),
  (1011, 5, DATE '2025-04-02', 'cancelled'),
  (1012, 1, DATE '2025-04-10', 'completed'),
  (1013, 6, DATE '2025-04-18', 'completed'),
  (1014, 2, DATE '2025-04-22', 'completed');

CREATE OR REPLACE TABLE Order_Items (
  order_item_id INT64,
  order_id INT64,
  product_id INT64,
  quantity INT64,
  discount NUMERIC
);

INSERT INTO Order_Items (order_item_id, order_id, product_id, quantity, discount)
VALUES
  (1, 1001, 101, 1, 0.05),
  (2, 1001, 102, 2, 0.00),
  (3, 1002, 103, 1, 0.10),
  (4, 1002, 102, 1, 0.00),
  (5, 1003, 104, 1, 0.05),
  (6, 1004, 105, 1, 0.10),
  (7, 1004, 106, 1, 0.10),
  (8, 1005, 101, 1, 0.00),
  (9, 1006, 104, 2, 0.05),
  (10, 1006, 107, 1, 0.10),
  (11, 1007, 103, 2, 0.05),
  (12, 1007, 102, 2, 0.05),
  (13, 1008, 106, 2, 0.10),
  (14, 1008, 107, 1, 0.00),
  (15, 1009, 105, 1, 0.05),
  (16, 1010, 101, 1, 0.10),
  (17, 1010, 104, 1, 0.10),
  (18, 1011, 106, 1, 0.00),
  (19, 1012, 102, 3, 0.00),
  (20, 1012, 103, 1, 0.05),
  (21, 1013, 101, 1, 0.00),
  (22, 1013, 107, 2, 0.05),
  (23, 1014, 104, 1, 0.05),
  (24, 1014, 103, 1, 0.00);

-- ============================================================
-- PART 2: ANALYTICAL QUERIES
-- Revenue formula: quantity * unit_price * (1 - discount)
-- Only completed orders are included in the sales analysis.
-- ============================================================

-- 1. Overall Sales Performance
SELECT
  COUNT(DISTINCT orders.order_id) AS total_completed_orders,
  SUM(order_items.quantity * products.unit_price * (1 - order_items.discount)) AS total_revenue,
  SUM(order_items.quantity) AS total_items_sold
FROM Orders AS orders
JOIN Order_Items AS order_items
  ON orders.order_id = order_items.order_id
JOIN Products AS products
  ON products.product_id = order_items.product_id
WHERE orders.status = 'completed';

-- 2. Product Performance
SELECT
  products.product_name,
  products.category,
  SUM(order_items.quantity) AS total_quantity_sold,
  SUM(order_items.quantity * products.unit_price * (1 - order_items.discount)) AS total_revenue
FROM Orders AS orders
JOIN Order_Items AS order_items
  ON orders.order_id = order_items.order_id
JOIN Products AS products
  ON products.product_id = order_items.product_id
WHERE orders.status = 'completed'
GROUP BY products.product_id, products.product_name, products.category
ORDER BY total_revenue DESC;

-- 3. Top Customers by Total Spending
SELECT
  customers.customer_id,
  customers.customer_name,
  customers.city,
  COUNT(DISTINCT orders.order_id) AS total_orders,
  SUM(order_items.quantity * products.unit_price * (1 - order_items.discount)) AS total_spent
FROM Customers AS customers
JOIN Orders AS orders
  ON customers.customer_id = orders.customer_id
JOIN Order_Items AS order_items
  ON orders.order_id = order_items.order_id
JOIN Products AS products
  ON products.product_id = order_items.product_id
WHERE orders.status = 'completed'
GROUP BY customers.customer_id, customers.customer_name, customers.city
ORDER BY total_spent DESC;

-- 4. Monthly Revenue Trend and Month-over-Month Change
WITH monthly_sales AS (
  SELECT
    DATE_TRUNC(orders.order_date, MONTH) AS month,
    SUM(order_items.quantity * products.unit_price * (1 - order_items.discount)) AS monthly_revenue
  FROM Orders AS orders
  JOIN Order_Items AS order_items
    ON orders.order_id = order_items.order_id
  JOIN Products AS products
    ON products.product_id = order_items.product_id
  WHERE orders.status = 'completed'
  GROUP BY month
),
monthly_comparison AS (
  SELECT
    month,
    monthly_revenue,
    LAG(monthly_revenue) OVER (ORDER BY month) AS previous_month_revenue
  FROM monthly_sales
)
SELECT
  month,
  monthly_revenue,
  previous_month_revenue,
  monthly_revenue - previous_month_revenue AS revenue_change,
  SAFE_DIVIDE(monthly_revenue - previous_month_revenue, previous_month_revenue) * 100
    AS revenue_change_percentage
FROM monthly_comparison
ORDER BY month;

-- 5. Top-Spending Customer(s) in Each City
WITH customer_spending AS (
  SELECT
    customers.customer_id,
    customers.customer_name,
    customers.city,
    SUM(order_items.quantity * products.unit_price * (1 - order_items.discount)) AS total_spent
  FROM Customers AS customers
  JOIN Orders AS orders
    ON customers.customer_id = orders.customer_id
  JOIN Order_Items AS order_items
    ON orders.order_id = order_items.order_id
  JOIN Products AS products
    ON products.product_id = order_items.product_id
  WHERE orders.status = 'completed'
  GROUP BY customers.customer_id, customers.customer_name, customers.city
)
SELECT
  customer_name,
  city,
  total_spent,
  RANK() OVER (PARTITION BY city ORDER BY total_spent DESC) AS city_rank
FROM customer_spending
QUALIFY city_rank = 1
ORDER BY city, city_rank, customer_name;

-- 6. Latest Completed Order per Customer
WITH ranked_orders AS (
  SELECT
    customers.customer_id,
    customers.customer_name,
    orders.order_id,
    orders.order_date,
    orders.status,
    ROW_NUMBER() OVER (
      PARTITION BY customers.customer_id
      ORDER BY orders.order_date DESC, orders.order_id DESC
    ) AS latest_order_rank
  FROM Orders AS orders
  JOIN Customers AS customers
    ON customers.customer_id = orders.customer_id
  WHERE orders.status = 'completed'
)
SELECT
  customer_name,
  order_id,
  order_date,
  status
FROM ranked_orders
WHERE latest_order_rank = 1
ORDER BY customer_name;

-- ============================================================
-- END OF PROJECT
-- ============================================================
