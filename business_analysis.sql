USE Avinash;

-- 1. Monthly Sales Analysis
SELECT
    DATE_FORMAT(order_date, '%Y-%m') AS month,
    COUNT(order_id) AS total_orders,
    SUM(total_amount) AS total_sales
FROM orders
GROUP BY DATE_FORMAT(order_date, '%Y-%m')
ORDER BY month;


-- 2. Top 10 Customers by Spending
SELECT
    c.customer_id,
    c.name,
    COUNT(o.order_id) AS total_orders,
    SUM(o.total_amount) AS total_spent
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.name
ORDER BY total_spent DESC
LIMIT 10;


-- 3. Product Performance Analysis
SELECT
    p.product_id,
    p.name,
    p.category,
    SUM(oi.quantity) AS units_sold,
    SUM(oi.quantity * oi.item_price) AS total_revenue
FROM products p
JOIN order_items oi
    ON p.product_id = oi.product_id
GROUP BY p.product_id, p.name, p.category
ORDER BY total_revenue DESC;


-- 4. Category-wise Sales Analysis
SELECT
    p.category,
    SUM(oi.quantity) AS units_sold,
    SUM(oi.quantity * oi.item_price) AS category_revenue
FROM products p
JOIN order_items oi
    ON p.product_id = oi.product_id
GROUP BY p.category
ORDER BY category_revenue DESC;


-- 5. Order Status Analysis
SELECT
    status,
    COUNT(order_id) AS total_orders,
    SUM(total_amount) AS total_order_value
FROM orders
GROUP BY status
ORDER BY total_orders DESC;


-- 6. Payment Method Analysis
SELECT
    method,
    COUNT(payment_id) AS total_payments,
    SUM(amount_paid) AS total_amount
FROM payments
GROUP BY method
ORDER BY total_amount DESC;


-- 7. Product Review Analysis
SELECT
    p.product_id,
    p.name,
    COUNT(r.review_id) AS total_reviews,
    ROUND(AVG(r.rating), 2) AS average_rating
FROM products p
JOIN product_reviews r
    ON p.product_id = r.product_id
GROUP BY p.product_id, p.name
ORDER BY average_rating DESC;


-- 8. Low Stock Products
SELECT
    product_id,
    name,
    category,
    stock_quantity
FROM products
WHERE stock_quantity < 10
ORDER BY stock_quantity ASC;
