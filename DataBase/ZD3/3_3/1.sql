WITH order_gaps AS (
    SELECT 
        customer_id, 
        created_at,
        LAG(created_at) OVER 
        (PARTITION BY customer_id ORDER BY created_at) 
        AS prev_order_at
    FROM "order"
)
SELECT 
    customer_id AS "ID клиента", 
    AVG(created_at - prev_order_at) AS "Среднее время"
FROM order_gaps 
WHERE prev_order_at IS NOT NULL
GROUP BY customer_id 
ORDER BY customer_id;