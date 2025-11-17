-- TASK 1

SELECT
    c.first_name || ' ' || c.last_name AS customer_name,
    ROUND(SUM(oi.quantity * oi.unit_price), 2) AS total_spend
FROM customers AS c
JOIN orders      AS o  ON o.customer_id = c.id
JOIN order_items AS oi ON oi.order_id   = o.id
GROUP BY c.id
ORDER BY total_spend DESC, customer_name
LIMIT 5;

-- TASK 2

SELECT
    p.category AS category,
    ROUND(SUM(oi.quantity * oi.unit_price), 2) AS revenue
FROM order_items AS oi
JOIN products    AS p ON p.id = oi.product_id
JOIN orders      AS o ON o.id = oi.order_id
GROUP BY p.category
ORDER BY revenue DESC, category;

SELECT
    p.category AS category,
    ROUND(SUM(oi.quantity * oi.unit_price), 2) AS revenue_delivered
FROM order_items AS oi
JOIN products    AS p ON p.id = oi.product_id
JOIN orders      AS o ON o.id = oi.order_id
WHERE o.status = 'Delivered'
GROUP BY p.category
ORDER BY revenue_delivered DESC, category;

-- TASK 3

WITH dept_avg AS (
    SELECT
        department_id,
        AVG(salary) AS avg_salary
    FROM employees
    GROUP BY department_id
)
SELECT
    e.first_name,
    e.last_name,
    d.name AS department_name,
    e.salary AS employee_salary,
    ROUND(da.avg_salary, 2) AS department_avg
FROM employees   AS e
JOIN departments AS d  ON d.id = e.department_id
JOIN dept_avg    AS da ON da.department_id = e.department_id
WHERE e.salary > da.avg_salary
ORDER BY d.name, e.salary DESC;

-- TASK 4

SELECT
    c.city,
    COUNT(*) AS gold_customer_count
FROM customers AS c
WHERE c.loyalty_level = 'Gold'
GROUP BY c.city
HAVING c.city IS NOT NULL
ORDER BY gold_customer_count DESC, c.city;

SELECT
    c.city,
    SUM(CASE WHEN c.loyalty_level = 'Gold'   THEN 1 ELSE 0 END) AS gold_count,
    SUM(CASE WHEN c.loyalty_level = 'Silver' THEN 1 ELSE 0 END) AS silver_count,
    SUM(CASE WHEN c.loyalty_level = 'Bronze' THEN 1 ELSE 0 END) AS bronze_count,
    COUNT(*) AS total_customers
FROM customers AS c
GROUP BY c.city
HAVING c.city IS NOT NULL
ORDER BY gold_count DESC, c.city;