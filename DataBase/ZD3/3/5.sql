WITH tx AS (
SELECT id, created_at, type, amount,
CASE WHEN type = 'purchase' THEN -amount 
ELSE amount END AS delta FROM transactions)

SELECT ROW_NUMBER() OVER w AS op_num, id, 
created_at, type, delta AS amount,
SUM(delta) OVER w AS balance,
ROUND(100.0 * delta / SUM(delta) OVER (), 2) AS pct_of_total,
COUNT(*) OVER () AS total_operations,
ROUND(AVG(delta) OVER (), 2) AS avg_amount
FROM tx
WINDOW w AS (ORDER BY created_at, 
id ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW)
ORDER BY created_at, id;