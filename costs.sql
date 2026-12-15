SELECT
    o.id AS order_id,
    p.code,
    l.quantity,
    c.material_cost,
    c.operation_cost,
    v.total AS sql_total
FROM orders o
JOIN order_lines l ON l.order_id = o.id
JOIN products p ON p.id = l.product_id
JOIN v_product_cost c ON c.id = p.id
JOIN v_order_cost v ON v.id = o.id
JOIN users u ON u.id = o.created_by
WHERE u.login = 'admin'
AND p.code = 'V19-01'
ORDER BY o.id;
