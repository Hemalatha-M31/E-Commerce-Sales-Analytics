USE ecommerce_analytics;

SELECT
    c.customer_name,
    o.order_id,
    o.order_date,
    o.order_status
FROM Customers c
INNER JOIN Orders o
ON c.customer_id = o.customer_id;

-- Query 2: Calculate Total Revenue

SELECT
    SUM(p.amount) AS total_revenue
FROM Payments p
INNER JOIN Orders o
ON p.order_id = o.order_id
WHERE p.payment_status = 'Paid'
AND o.order_status = 'Completed';


-- Query 3: Monthly Sales Analysis

SELECT
    YEAR(p.payment_date) AS sales_year,
    MONTH(p.payment_date) AS sales_month,
    SUM(p.amount) AS monthly_sales
FROM Payments p
INNER JOIN Orders o
ON p.order_id = o.order_id
WHERE p.payment_status = 'Paid'
AND o.order_status = 'Completed'
GROUP BY
    YEAR(p.payment_date),
    MONTH(p.payment_date)
ORDER BY
    sales_year,
    sales_month;


-- Query 4: Top-Selling Products

SELECT
    p.product_name,
    SUM(oi.quantity) AS total_quantity_sold,
    SUM(oi.quantity * oi.unit_price) AS total_sales
FROM Products p
INNER JOIN Order_Items oi
ON p.product_id = oi.product_id
INNER JOIN Orders o
ON oi.order_id = o.order_id
WHERE o.order_status = 'Completed'
GROUP BY
    p.product_id,
    p.product_name
ORDER BY
    total_quantity_sold DESC;


-- Query 5: Identify Repeat Customers

SELECT
    c.customer_name,
    COUNT(o.order_id) AS total_orders
FROM Customers c
INNER JOIN Orders o
ON c.customer_id = o.customer_id
WHERE o.order_status = 'Completed'
GROUP BY
    c.customer_id,
    c.customer_name
HAVING COUNT(o.order_id) > 1
ORDER BY total_orders DESC;


-- Query 6: Average Order Value

SELECT
    AVG(p.amount) AS average_order_value
FROM Payments p
INNER JOIN Orders o
ON p.order_id = o.order_id
WHERE p.payment_status = 'Paid'
AND o.order_status = 'Completed';


-- Query 7: Identify Inactive Customers

SELECT
    customer_id,
    customer_name,
    email,
    city
FROM Customers
WHERE customer_id NOT IN (
    SELECT customer_id
    FROM Orders
    WHERE order_status = 'Completed'
);


-- Query 8: Customer-wise Spending using CTE

WITH CustomerSpending AS (
    SELECT
        c.customer_id,
        c.customer_name,
        SUM(p.amount) AS total_spending
    FROM Customers c
    INNER JOIN Orders o
        ON c.customer_id = o.customer_id
    INNER JOIN Payments p
        ON o.order_id = p.order_id
    WHERE o.order_status = 'Completed'
      AND p.payment_status = 'Paid'
    GROUP BY
        c.customer_id,
        c.customer_name
)

SELECT *
FROM CustomerSpending
ORDER BY total_spending DESC;


-- Query 9: Rank Products by Sales

WITH ProductSales AS (
    SELECT
        p.product_id,
        p.product_name,
        SUM(oi.quantity * oi.unit_price) AS total_sales
    FROM Products p
    INNER JOIN Order_Items oi
        ON p.product_id = oi.product_id
    INNER JOIN Orders o
        ON oi.order_id = o.order_id
    WHERE o.order_status = 'Completed'
    GROUP BY
        p.product_id,
        p.product_name
)

SELECT
    product_name,
    total_sales,
    RANK() OVER (
        ORDER BY total_sales DESC
    ) AS sales_rank
FROM ProductSales;


-- Query 10: Identify Inactive Customers (Last 90 Days)

SELECT
    c.customer_id,
    c.customer_name,
    c.city,
    MAX(o.order_date) AS last_order_date
FROM Customers c
LEFT JOIN Orders o
    ON c.customer_id = o.customer_id
    AND o.order_status = 'Completed'
GROUP BY
    c.customer_id,
    c.customer_name,
    c.city
HAVING
    MAX(o.order_date) IS NULL
    OR MAX(o.order_date) < DATE_SUB(
        '2025-06-30',
        INTERVAL 90 DAY
    );
