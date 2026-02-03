SELECT
    p.product_id,
    p.product_name,
    p.avg_rating,
    SUM(oi.quantity) AS units_sold,
    SUM(oi.quantity * oi.item_price) AS total_revenue
FROM products p
JOIN order_items oi
    ON p.product_id = oi.product_id
WHERE oi.quantity > 0
GROUP BY
    p.product_id,
    p.product_name,
    p.avg_rating
ORDER BY p.avg_rating DESC;
