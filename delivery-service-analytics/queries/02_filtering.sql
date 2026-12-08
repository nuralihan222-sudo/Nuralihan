-- 1. Express тапсырыстар
SELECT * FROM orders WHERE delivery_type = 'express';
-- 2. 10 000 – 30 000 теңге арасындағы тапсырыстар
SELECT order_id, total_amount FROM orders WHERE total_amount BETWEEN 10000 AND 30000;
-- 3. Белсенді курьерлер
SELECT full_name FROM couriers WHERE status = 'active';
-- 4. Аты "A" әрпінен басталатын тұтынушылар
SELECT full_name FROM customers WHERE full_name LIKE 'A%';
-- 5. Әлі жеткізілмеген жеткізулер
SELECT delivery_id, order_id FROM deliveries WHERE delivered_at IS NULL;
-- 6. Төмен рейтинг (<= 3)
SELECT delivery_id, rating, comment FROM customer_feedback WHERE rating <= 3;
-- 7. Center және Medeu аймақтарындағы мекенжайлар
SELECT * FROM customer_addresses WHERE zone_id IN (1, 2);
