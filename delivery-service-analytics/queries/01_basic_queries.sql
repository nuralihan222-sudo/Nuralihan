-- 1. Барлық тұтынушылар
SELECT * FROM customers;
-- 2. Курьерлердің аты мен телефоны
SELECT full_name AS courier, phone FROM couriers ORDER BY full_name;
-- 3. Ең қымбат 5 тапсырыс
SELECT order_id, total_amount FROM orders ORDER BY total_amount DESC LIMIT 5;
-- 4. Көлік түрлері (қайталанбай)
SELECT DISTINCT vehicle_type FROM vehicles;
-- 5. Аймақ тарифтері
SELECT zone_id, delivery_type, base_price, price_per_km FROM delivery_prices ORDER BY zone_id, delivery_type;
