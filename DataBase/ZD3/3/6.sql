WITH tx AS (
SELECT id, created_at, type, amount,
CASE WHEN type = 'purchase' THEN -amount 
ELSE amount END AS delta FROM transactions)

SELECT * FROM (
SELECT ROW_NUMBER() OVER w AS op_num, id, 
created_at, type, delta AS amount,
SUM(delta) OVER w AS balance
FROM tx
WINDOW w AS (ORDER BY created_at, id 
ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW)
) sub
WHERE balance < 0 ORDER BY created_at, id;