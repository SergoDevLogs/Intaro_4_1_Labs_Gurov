WITH order_with_prev AS (
    SELECT 
        o.*, 
        LAG(created_at) OVER 
        (PARTITION BY manager_id ORDER BY created_at) AS prev_at 
    FROM "order" o
)
SELECT 
    manager_id AS "ID менеджера", 
    AVG(created_at - prev_at) 
    FILTER (WHERE status_id = 4) AS "Среднее время",
    ROUND(1.0 * COUNT(*) 
    FILTER (WHERE status_id = 5) / COUNT(*), 4) AS "Доля отмененных",
    SUM(total_sum) FILTER (WHERE status_id = 4) AS "Сумма выполненных",
    ROUND(AVG(total_sum), 2) AS "Средняя стоимость"
FROM order_with_prev 
GROUP BY manager_id 
ORDER BY manager_id;