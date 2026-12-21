WITH visit_stats AS (
    SELECT 
        utm_source, 
        COUNT(*) AS visits_count 
    FROM customer_visit 
    GROUP BY utm_source
),
order_stats AS (
    SELECT 
        utm_source, 
        COUNT(*) AS orders_created, 
        COUNT(*) FILTER (WHERE is_paid = true) AS orders_paid,
        COUNT(*) FILTER (WHERE status_id = 4) AS orders_done 
    FROM "order" 
    GROUP BY utm_source
)
SELECT 
    COALESCE(v.utm_source, o.utm_source) AS "Источник трафика", 
    COALESCE(v.visits_count, 0) AS "Количество визитов", 
    COALESCE(o.orders_created, 0) AS "Количество созданных заказов", 
    COALESCE(o.orders_paid, 0) AS "Количество оплаченных заказов", 
    COALESCE(o.orders_done, 0) AS "Количество выполненных заказов"
FROM visit_stats v 
FULL JOIN order_stats o ON o.utm_source = v.utm_source 
ORDER BY 1;