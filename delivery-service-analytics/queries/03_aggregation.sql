-- 1. Тапсырыс саны, жалпы сома, орташа чек
SELECT COUNT(*) AS orders_cnt, SUM(total_amount) AS total_sum, ROUND(AVG(total_amount),2) AS avg_check FROM orders;
-- 2. Статус бойынша тапсырыстар
SELECT status, COUNT(*) AS cnt FROM orders GROUP BY status ORDER BY cnt DESC;
-- 3. Курьер бойынша жеткізулер және қашықтық
SELECT courier_id, COUNT(*) AS deliveries, SUM(distance_km) AS total_km
FROM deliveries GROUP BY courier_id ORDER BY deliveries DESC;
-- 4. HAVING: кемінде 2 жеткізу жасаған курьерлер
SELECT courier_id, COUNT(*) AS cnt FROM deliveries GROUP BY courier_id HAVING COUNT(*) >= 2;
-- 5. Төлем әдісі бойынша түсім
SELECT method, SUM(amount) AS revenue FROM payments WHERE status = 'paid' GROUP BY method;
-- 6. Мәселе түрлері бойынша саны
SELECT issue_type, COUNT(*) FROM delivery_issues GROUP BY issue_type;
