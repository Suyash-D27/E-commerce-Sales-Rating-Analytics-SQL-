SELECT
    CASE
        WHEN age_imputed < 25 THEN 'Under 25'
        WHEN age_imputed BETWEEN 25 AND 40 THEN '25-40'
        ELSE '40+'
    END AS age_group,
    SUM(oi.quantity * oi.item_price) AS total_revenue
FROM (
    SELECT
        customer_id,
        COALESCE(
            age,
            (SELECT ROUND(AVG(age)) FROM customers WHERE age IS NOT NULL)
        ) AS age_imputed
    FROM customers
) c
JOIN orders o
    ON c.customer_id = o.customer_id
JOIN order_items oi
    ON o.order_id = oi.order_id
WHERE oi.quantity > 0
GROUP BY age_group
ORDER BY total_revenue DESC;
