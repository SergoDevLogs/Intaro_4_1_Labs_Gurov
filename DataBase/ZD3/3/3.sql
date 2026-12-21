WITH tx AS (
SELECT id, created_at, type, amount,
CASE WHEN type = 'purchase' THEN -amount 
ELSE amount END 
AS delta FROM transactions)

SELECT ROW_NUMBER() OVER (ORDER BY created_at, id) AS op_num,
id, created_at, type, delta AS amount,
SUM(delta) OVER (ORDER BY created_at, id 
ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS balance
FROM tx ORDER BY created_at, id;

/* Соответствия API нет */