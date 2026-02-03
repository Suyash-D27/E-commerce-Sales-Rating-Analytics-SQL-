-- Clean sales data (exclude cancelled items)
SELECT
    order_item_id,
    order_id,
    product_id,
    quantity,
    item_price,
    rating,
    reviewed_at
FROM order_items
WHERE quantity > 0;
