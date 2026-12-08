-- A1. Орташа жеткізу уақыты (минут)
SELECT ROUND(AVG(EXTRACT(EPOCH FROM (delivered_at - assigned_at)) / 60), 1) AS avg_delivery_min
FROM deliveries WHERE delivered_at IS NOT NULL;

-- A2. Жеткізу түрі бойынша орташа уақыт
SELECT o.delivery_type,
       ROUND(AVG(EXTRACT(EPOCH FROM (d.delivered_at - d.assigned_at)) / 60), 1) AS avg_min
FROM deliveries d JOIN orders o ON o.order_id = d.order_id
WHERE d.delivered_at IS NOT NULL GROUP BY o.delivery_type;

-- B. Ең белсенді курьерлер
SELECT cr.full_name, COUNT(d.delivery_id) AS deliveries, SUM(d.distance_km) AS total_km,
       ROUND(AVG(f.rating), 2) AS avg_rating
FROM couriers cr
JOIN deliveries d ON d.courier_id = cr.courier_id
LEFT JOIN customer_feedback f ON f.delivery_id = d.delivery_id
GROUP BY cr.full_name ORDER BY deliveries DESC, avg_rating DESC;

-- C. Кешіктірілген тапсырыстар пайызы
SELECT COUNT(*) FILTER (WHERE delivered_at > expected_at) AS delayed,
       COUNT(*) AS delivered_total,
       ROUND(100.0 * COUNT(*) FILTER (WHERE delivered_at > expected_at) / COUNT(*), 1) AS delayed_pct
FROM deliveries WHERE delivered_at IS NOT NULL;

-- D. Аймақтық сұраныс
SELECT z.zone_name, COUNT(o.order_id) AS orders_cnt,
       SUM(d.delivery_fee) AS delivery_revenue, ROUND(AVG(d.distance_km), 1) AS avg_km
FROM delivery_zones z
JOIN customer_addresses a ON a.zone_id = z.zone_id
JOIN orders o     ON o.address_id = a.address_id
JOIN deliveries d ON d.order_id = o.order_id
GROUP BY z.zone_name ORDER BY orders_cnt DESC;

-- E. Аймақ тарифі бойынша бағаны есептеу және тексеру
SELECT d.delivery_id, z.zone_name, o.delivery_type, d.distance_km,
       p.base_price + d.distance_km * p.price_per_km AS calculated_fee,
       d.delivery_fee,
       (p.base_price + d.distance_km * p.price_per_km = d.delivery_fee) AS fee_is_correct
FROM deliveries d
JOIN delivery_prices p ON p.price_id = d.price_id
JOIN delivery_zones z  ON z.zone_id = p.zone_id
JOIN orders o          ON o.order_id = d.order_id;

-- F. Мәселе түрлері және рейтингке әсері
SELECT i.issue_type, COUNT(*) AS cnt, ROUND(AVG(f.rating), 2) AS avg_rating
FROM delivery_issues i LEFT JOIN customer_feedback f ON f.delivery_id = i.delivery_id
GROUP BY i.issue_type;

-- G. Курьерлердің жұмыс сағаты
SELECT cr.full_name, ROUND(SUM(EXTRACT(EPOCH FROM (s.shift_end - s.shift_start)) / 3600), 1) AS hours
FROM courier_shifts s JOIN couriers cr ON cr.courier_id = s.courier_id
GROUP BY cr.full_name ORDER BY hours DESC;
