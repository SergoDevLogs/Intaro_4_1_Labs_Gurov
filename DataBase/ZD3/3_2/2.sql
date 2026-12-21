WITH pages_per_visit AS (
    SELECT 
        visit_id, 
        COUNT(*) AS page_count 
    FROM customer_visit_page 
    GROUP BY visit_id
)
SELECT 
    v.customer_id AS "ID клиента", 
    AVG(p.page_count) AS "Среднее просмотров"
FROM customer_visit v 
JOIN pages_per_visit p ON p.visit_id = v.id
GROUP BY v.customer_id 
ORDER BY v.customer_id;