-- CHECK шектеулері
ALTER TABLE vehicles   ADD CONSTRAINT chk_vehicle_type   CHECK (vehicle_type IN ('bicycle','scooter','car','van'));
ALTER TABLE vehicles   ADD CONSTRAINT chk_capacity       CHECK (capacity_kg > 0);
ALTER TABLE couriers   ADD CONSTRAINT chk_courier_status CHECK (status IN ('active','inactive'));
ALTER TABLE orders     ADD CONSTRAINT chk_order_type     CHECK (delivery_type IN ('standard','express'));
ALTER TABLE orders     ADD CONSTRAINT chk_order_status   CHECK (status IN ('new','assigned','in_transit','delivered','cancelled'));
ALTER TABLE orders     ADD CONSTRAINT chk_order_amount   CHECK (total_amount >= 0);
ALTER TABLE delivery_prices ADD CONSTRAINT chk_price_positive CHECK (base_price >= 0 AND price_per_km >= 0);
ALTER TABLE deliveries ADD CONSTRAINT chk_distance       CHECK (distance_km > 0);
ALTER TABLE deliveries ADD CONSTRAINT chk_fee            CHECK (delivery_fee >= 0);
ALTER TABLE deliveries ADD CONSTRAINT chk_delivery_time  CHECK (delivered_at IS NULL OR delivered_at >= assigned_at);
ALTER TABLE deliveries ADD CONSTRAINT chk_delivery_status CHECK (current_status IN ('assigned','picked_up','in_transit','delivered','failed'));
ALTER TABLE payments   ADD CONSTRAINT chk_payment_method CHECK (method IN ('card','cash','kaspi'));
ALTER TABLE payments   ADD CONSTRAINT chk_payment_status CHECK (status IN ('pending','paid','refunded'));
ALTER TABLE payments   ADD CONSTRAINT chk_payment_amount CHECK (amount >= 0);
ALTER TABLE courier_shifts ADD CONSTRAINT chk_shift_time CHECK (shift_end > shift_start);
ALTER TABLE customer_feedback ADD CONSTRAINT chk_rating  CHECK (rating BETWEEN 1 AND 5);
ALTER TABLE delivery_issues ADD CONSTRAINT chk_issue_type CHECK (issue_type IN ('late','damaged','wrong_address','no_answer'));

-- Индекстер (JOIN және фильтр жылдамдығы үшін)
CREATE INDEX idx_orders_customer      ON orders(customer_id);
CREATE INDEX idx_orders_date          ON orders(order_date);
CREATE INDEX idx_deliveries_courier   ON deliveries(courier_id);
CREATE INDEX idx_status_history_deliv ON delivery_status_history(delivery_id, changed_at);
CREATE INDEX idx_shifts_courier       ON courier_shifts(courier_id);
CREATE INDEX idx_addresses_zone       ON customer_addresses(zone_id);
