UPDATE products p
SET avg_rating = r.avg_rating
FROM (
    SELECT
        product_id,
        ROUND(AVG(rating), 2) AS avg_rating
    FROM order_items
    WHERE rating IS NOT NULL
      AND quantity > 0
    GROUP BY product_id
) r
WHERE p.product_id = r.product_id;
