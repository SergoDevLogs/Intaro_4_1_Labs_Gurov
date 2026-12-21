WITH order_with_prev AS (
    SELECT 
        o.*, 
        LAG(created_at) OVER (PARTITION BY manager_id ORDER BY created_at) AS prev_at 
    FROM "order" o
),
manager_stats AS (
    SELECT 
        manager_id, 
        1.0 * COUNT(*) FILTER 
        (WHERE status_id = 4) / COUNT(*) AS done_share,
        AVG(created_at - prev_at) FILTER 
        (WHERE status_id = 4) AS avg_done_time,
        1.0 * COUNT(*) FILTER 
        (WHERE status_id = 5) / COUNT(*) AS cancel_share
    FROM order_with_prev 
    GROUP BY manager_id
),
overall_stats AS (
    SELECT 
        1.0 * COUNT(*) FILTER 
        (WHERE status_id = 4) / COUNT(*) AS done_share,
        AVG(created_at - prev_at) FILTER 
        (WHERE status_id = 4) AS avg_done_time,
        1.0 * COUNT(*) FILTER 
        (WHERE status_id = 5) / COUNT(*) AS cancel_share
    FROM order_with_prev
)
SELECT 
    m.manager_id AS "ID менеджера",
    ROUND(
        (m.done_share - o.done_share) 
        + (EXTRACT(EPOCH FROM m.avg_done_time) 
        - EXTRACT(EPOCH FROM o.avg_done_time)) 
        - (m.cancel_share - o.cancel_share)
    , 2) AS "Рейтинг менеджера"
FROM manager_stats m 
CROSS JOIN overall_stats o 
ORDER BY "Рейтинг менеджера" DESC;