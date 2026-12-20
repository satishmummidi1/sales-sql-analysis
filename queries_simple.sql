-- E-commerce sales analysis (SQL)
-- Tables: customers, products, orders

-- 1. Overall numbers
SELECT COUNT(*) AS total_orders,
       COUNT(DISTINCT customer_id) AS total_customers,
       ROUND(SUM(net_revenue), 0) AS revenue,
       ROUND(SUM(profit), 0) AS profit,
       ROUND(100.0 * SUM(profit) / SUM(net_revenue), 1) AS margin_pct
FROM orders;

-- 2. Category wise revenue and profit
SELECT p.category,
       ROUND(SUM(o.net_revenue), 0) AS revenue,
       ROUND(SUM(o.profit), 0) AS profit
FROM orders o
JOIN products p ON o.product_id = p.product_id
GROUP BY p.category
ORDER BY revenue DESC;

-- 3. Region wise revenue and profit
SELECT c.region,
       ROUND(SUM(o.net_revenue), 0) AS revenue,
       ROUND(SUM(o.profit), 0) AS profit
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
GROUP BY c.region
ORDER BY revenue DESC;

-- 4. Top 5 states by revenue (with rank)
SELECT c.state,
       ROUND(SUM(o.net_revenue), 0) AS revenue,
       RANK() OVER (ORDER BY SUM(o.net_revenue) DESC) AS state_rank
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
GROUP BY c.state
ORDER BY state_rank
LIMIT 5;

-- 5. Sale days vs normal days
SELECT sale_event,
       COUNT(*) AS orders,
       COUNT(DISTINCT order_day) AS days,
       ROUND(SUM(net_revenue) / COUNT(DISTINCT order_day), 0) AS revenue_per_day,
       ROUND(100.0 * SUM(profit) / SUM(net_revenue), 1) AS margin_pct
FROM orders
GROUP BY sale_event;

-- 6. Discount vs profit margin
SELECT CASE WHEN discount_pct = 0 THEN 'No discount'
            WHEN discount_pct <= 15 THEN '5-15%'
            WHEN discount_pct <= 25 THEN '20-25%'
            WHEN discount_pct = 30 THEN '30%'
            ELSE '35-50%' END AS discount_band,
       COUNT(*) AS orders,
       ROUND(100.0 * SUM(profit) / SUM(net_revenue), 1) AS margin_pct
FROM orders
GROUP BY discount_band
ORDER BY MIN(discount_pct);

-- 7. Loss making orders (profit below 0)
SELECT COUNT(*) AS loss_orders,
       ROUND(SUM(profit), 0) AS total_loss,
       ROUND(AVG(discount_pct), 1) AS avg_discount
FROM orders
WHERE profit < 0;

-- 8. New vs returning customers
SELECT c.customer_segment,
       COUNT(*) AS orders,
       ROUND(SUM(o.net_revenue), 0) AS revenue,
       ROUND(AVG(o.net_revenue), 0) AS avg_order_value
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
GROUP BY c.customer_segment;

-- 9. Payment method: orders and return rate
SELECT payment_method,
       COUNT(*) AS orders,
       ROUND(100.0 * SUM(CASE WHEN returned = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 1) AS return_rate_pct
FROM orders
GROUP BY payment_method
ORDER BY orders DESC;

-- 10. Top 10 customers by spend
SELECT c.customer_name, c.city,
       COUNT(*) AS orders,
       ROUND(SUM(o.net_revenue), 0) AS total_spend
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
GROUP BY c.customer_id, c.customer_name, c.city
ORDER BY total_spend DESC
LIMIT 10;

-- 11. How many customers ordered more than once
SELECT COUNT(*) AS repeat_customers
FROM (SELECT customer_id
      FROM orders
      GROUP BY customer_id
      HAVING COUNT(*) > 1) t;
