SELECT 
    c.id AS "ID клиента", 
    COALESCE(v.visits_count, 0) AS "Количество визитов", 
    COALESCE(o.orders_count, 0) AS "Количество заказов"
FROM customer c
LEFT JOIN (
    SELECT customer_id, COUNT(*) AS visits_count 
    FROM customer_visit 
    GROUP BY customer_id
) v ON v.customer_id = c.id
LEFT JOIN (
    SELECT customer_id, COUNT(*) AS orders_count 
    FROM "order" 
    GROUP BY customer_id
) o ON o.customer_id = c.id
ORDER BY c.id;