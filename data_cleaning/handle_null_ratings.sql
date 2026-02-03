SELECT
    oi.order_item_id,
    oi.order_id,
    oi.product_id,
    oi.quantity,
    oi.item_price,
    COALESCE(
        oi.rating,
        (
            SELECT ROUND(AVG(oi2.rating), 2)
            FROM order_items oi2
            WHERE oi2.product_id = oi.product_id
              AND oi2.rating IS NOT NULL
              AND oi2.quantity > 0
        )
    ) AS rating_imputed
FROM order_items oi
WHERE oi.quantity > 0;
