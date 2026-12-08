-- 1. Тапсырыс + тұтынушы
SELECT o.order_id, c.full_name, o.total_amount, o.status
FROM orders o JOIN customers c ON c.customer_id = o.customer_id;

-- 2. Жеткізу + курьер + көлік
SELECT d.delivery_id, cr.full_name AS courier, v.vehicle_type, d.distance_km
FROM deliveries d
JOIN couriers cr ON cr.courier_id = d.courier_id
LEFT JOIN vehicles v ON v.vehicle_id = cr.vehicle_id;

-- 3. Жеткізусіз тапсырыстар (LEFT JOIN)
SELECT o.order_id, o.status
FROM orders o LEFT JOIN deliveries d ON d.order_id = o.order_id
WHERE d.delivery_id IS NULL;

-- 4. Толық тізбек: тұтынушы -> мекенжай -> аймақ -> тапсырыс -> жеткізу -> курьер
SELECT c.full_name AS customer, z.zone_name, o.order_id, d.delivery_fee, cr.full_name AS courier
FROM orders o
JOIN customers c          ON c.customer_id = o.customer_id
JOIN customer_addresses a ON a.address_id  = o.address_id
JOIN delivery_zones z     ON z.zone_id     = a.zone_id
JOIN deliveries d         ON d.order_id    = o.order_id
JOIN couriers cr          ON cr.courier_id = d.courier_id;

-- 5. Жеткізу + пікір + мәселе
SELECT d.delivery_id, f.rating, i.issue_type
FROM deliveries d
LEFT JOIN customer_feedback f ON f.delivery_id = d.delivery_id
LEFT JOIN delivery_issues i   ON i.delivery_id = d.delivery_id
ORDER BY d.delivery_id;
