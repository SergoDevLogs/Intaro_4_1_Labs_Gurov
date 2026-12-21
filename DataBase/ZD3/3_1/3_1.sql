WITH status_history AS (
SELECT order_id, created_at, new_value::int AS status_id
FROM order_history 
WHERE field_name = 'status_id'), status_durations AS (
SELECT order_id, status_id, created_at AS status_start,
LEAD(created_at) OVER (
PARTITION BY order_id 
ORDER BY created_at) AS status_end
FROM status_history)

SELECT status_id AS "Статус", 
AVG(status_end - status_start) AS "Среднее время"
FROM status_durations
WHERE status_end IS NOT NULL
GROUP BY status_id
ORDER BY status_id;