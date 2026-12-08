-- CASE: тапсырыс санаты
SELECT order_id, total_amount,
  CASE WHEN total_amount >= 50000 THEN 'Premium'
       WHEN total_amount >= 15000 THEN 'Standard'
       ELSE 'Small' END AS order_class
FROM orders;

-- CASE: рейтинг сипаттамасы
SELECT delivery_id, rating,
  CASE WHEN rating = 5 THEN 'Excellent' WHEN rating >= 4 THEN 'Good'
       WHEN rating = 3 THEN 'Average' ELSE 'Bad' END AS rating_label
FROM customer_feedback;

-- Бизнес-функция: жаңа тапсырысқа курьер тағайындау + баға есептеу
BEGIN;
INSERT INTO deliveries (order_id, courier_id, price_id, distance_km, delivery_fee, assigned_at, expected_at, current_status)
SELECT 11, 1, p.price_id, 3.5, p.base_price + 3.5 * p.price_per_km,
       '2026-12-01 09:00', '2026-12-01 10:30', 'assigned'
FROM delivery_prices p WHERE p.zone_id = 1 AND p.delivery_type = 'standard';
UPDATE orders SET status = 'assigned' WHERE order_id = 11;
INSERT INTO delivery_status_history (delivery_id, status, changed_at)
SELECT delivery_id, 'assigned', assigned_at FROM deliveries WHERE order_id = 11;
COMMIT;

-- Бизнес-функция: жеткізу статусын жаңарту
BEGIN;
UPDATE deliveries SET current_status = 'delivered', delivered_at = '2026-12-01 10:10' WHERE order_id = 9;
UPDATE orders SET status = 'delivered' WHERE order_id = 9;
INSERT INTO delivery_status_history (delivery_id, status, changed_at)
SELECT delivery_id, 'delivered', delivered_at FROM deliveries WHERE order_id = 9;
UPDATE payments SET status = 'paid', paid_at = '2026-12-01 10:10' WHERE order_id = 9;
COMMIT;

-- UPDATE: курьерді белсенді емес ету
UPDATE couriers SET status = 'inactive' WHERE courier_id = 6;

-- DELETE: бас тартылған тапсырыс (алдымен төлем жазбасы)
DELETE FROM payments WHERE order_id = 12;
DELETE FROM orders   WHERE order_id = 12 AND status = 'cancelled';
