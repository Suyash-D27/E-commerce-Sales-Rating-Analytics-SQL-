SELECT
    p.product_id,
    p.product_name,
    SUM(oi.quantity * oi.item_price) AS total_revenue
FROM order_items oi
JOIN products p
    ON oi.product_id = p.product_id
WHERE oi.quantity > 0
GROUP BY
    p.product_id,
    p.product_name
ORDER BY total_revenue DESC;
