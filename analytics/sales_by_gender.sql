SELECT
    c.gender,
    SUM(oi.quantity * oi.item_price) AS total_revenue
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
JOIN order_items oi
    ON o.order_id = oi.order_id
WHERE oi.quantity > 0
GROUP BY c.gender
ORDER BY total_revenue DESC;
