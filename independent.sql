WITH m AS (
    SELECT 10 AS cost UNION ALL SELECT 20
),
op AS (
    SELECT 3 AS cost UNION ALL SELECT 7
)
SELECT CONCAT(
    'Order #', l.order_id,
    ' | V19-01 | Q = ', l.quantity,
    ' | Expected: ',
    ROUND(l.quantity * (
        0.031*614 + 2*133 + 4*197 +
        4*321 + 3345 + 0.85*1590 +
        1.5*640 + 0.5*1140
    ),2),
    ' | SQL: ', v.total
) AS result
FROM order_lines l
JOIN v_order_cost v ON v.id=l.order_id
WHERE l.product_id=1 AND l.quantity IN (4,5,6)

UNION ALL

SELECT CONCAT(
    'Correct unit cost: ',
    ROUND(material_cost+operation_cost,3)
)
FROM v_product_cost
WHERE id=1

UNION ALL

SELECT CONCAT(
    'Direct JOIN: ',
    COUNT(*),
    ' rows | Wrong unit cost: ',
    ROUND(SUM(n.norm*ma.price+k.hours*o.rate_hour),3)
)
FROM material_norms n
JOIN materials ma ON ma.id=n.material_id
JOIN operation_norms k ON k.product_id=n.product_id
JOIN operations o ON o.id=k.operation_id
WHERE n.product_id=1

UNION ALL

SELECT CONCAT(
    'Test 2x2 | Correct: ',
    (SELECT SUM(cost) FROM m)+(SELECT SUM(cost) FROM op),
    ' | Wrong JOIN: ',
    SUM(m.cost+op.cost)
)
FROM m CROSS JOIN op;
