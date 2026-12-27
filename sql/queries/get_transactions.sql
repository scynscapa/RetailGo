-- name: GetTransactions :many
SELECT 
    t.transaction_id,
    t.customer_id,
    t.transaction_date,
    jsonb_agg(
        jsonb_build_object(
            'item_id', ti.item_id,
            'transaction_id', ti.transaction_id,
            'quantity', ti.quantity,
            'price', ti.price
        ) ORDER BY ti.item_id
    ) AS items
FROM transactions t
JOIN transaction_items ti ON t.transaction_id = ti.transaction_id
GROUP BY t.transaction_id, t.customer_id, t.transaction_date
HAVING COUNT(ti.quantity) > 0;

--HAVING COUNT(ti.item_id) > 1;