SELECT
    p.id AS production_id,
    p.order_id,
    DATE_FORMAT(p.launch_date,'%d.%m.%Y') AS launch_date,
    p.department,
    a.id AS event_id,
    COALESCE(a.old_status, 'NULL') AS old_status,
    a.new_status,
    DATE_FORMAT(a.changed_at,'%d.%m.%Y %H:%i:%s') AS changed_at
FROM production_orders p
JOIN order_audit a ON a.order_id = p.order_id
WHERE p.order_id = 1
ORDER BY a.id;
