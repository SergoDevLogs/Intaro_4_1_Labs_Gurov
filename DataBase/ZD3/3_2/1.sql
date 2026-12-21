SELECT customer_id AS "ID клиента", 
MAX(created_at) AS "Дата последнего визита"
FROM customer_visit 
GROUP BY customer_id 
ORDER BY customer_id;