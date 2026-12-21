WITH avg_visit AS (
    SELECT 
        customer_id, 
        AVG(visit_length) AS avg_length 
    FROM customer_visit 
    GROUP BY customer_id
)
SELECT 
    v.customer_id AS "ID клиента", 
    p.page AS "Адреса страниц"
FROM customer_visit v
JOIN avg_visit a ON a.customer_id = v.customer_id
JOIN customer_visit_page p ON p.visit_id = v.id
WHERE v.visit_length > a.avg_length 
ORDER BY v.customer_id, p.page;