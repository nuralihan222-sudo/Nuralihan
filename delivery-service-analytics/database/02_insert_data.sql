INSERT INTO delivery_zones (zone_name, city, center_lat, center_lon, radius_km) VALUES
('Center',   'Almaty', 43.238949, 76.889709, 4),
('Medeu',    'Almaty', 43.250000, 76.960000, 6),
('Alatau',   'Almaty', 43.320000, 76.850000, 9),
('Turksib',  'Almaty', 43.330000, 76.960000, 12);

INSERT INTO customers (full_name, phone, email, registered_at) VALUES
('Aigerim Nurlanova', '+77011110001', 'aigerim@mail.kz',  '2026-09-01 10:00'),
('Dias Serikov',      '+77011110002', 'dias@mail.kz',     '2026-09-05 12:30'),
('Madina Kenzhebay',  '+77011110003', 'madina@mail.kz',   '2026-09-10 09:15'),
('Arman Bekov',       '+77011110004', 'arman@mail.kz',    '2026-09-18 18:40'),
('Zarina Omarova',    '+77011110005', 'zarina@mail.kz',   '2026-10-01 11:00'),
('Nursultan Akhmet',  '+77011110006', 'nursultan@mail.kz','2026-10-07 14:20'),
('Aliya Tulegen',     '+77011110007', 'aliya@mail.kz',    '2026-10-15 16:05'),
('Timur Zhaksylyk',   '+77011110008', 'timur@mail.kz',    '2026-10-20 08:50');

INSERT INTO customer_addresses (customer_id, zone_id, street, building, apartment, is_default) VALUES
(1, 1, 'Abay Ave',        '10', '12', TRUE),
(2, 2, 'Al-Farabi Ave',   '77', '45', TRUE),
(3, 1, 'Dostyk Ave',      '120','8',  TRUE),
(4, 3, 'Rayymbek Ave',    '200','31', TRUE),
(5, 4, 'Suyunbay Ave',    '15', '2',  TRUE),
(6, 2, 'Navoi St',        '33', '90', TRUE),
(7, 3, 'Zhandosov St',    '5',  '17', TRUE),
(8, 4, 'Bukhar Zhyrau St','48', '64', TRUE),
(1, 2, 'Timiryazev St',   '42', '5',  FALSE);

INSERT INTO vehicles (plate_number, vehicle_type, capacity_kg) VALUES
('123ABC02', 'car',     200),
('456DEF02', 'scooter',  30),
('789GHI02', 'van',     800),
('321JKL02', 'bicycle',  15),
('654MNO02', 'car',     250);

INSERT INTO couriers (full_name, phone, vehicle_id, hired_at, status) VALUES
('Bauyrzhan Sadykov', '+77021230001', 1, '2025-03-01', 'active'),
('Yerlan Mukhamed',   '+77021230002', 2, '2025-06-15', 'active'),
('Saltanat Ibray',    '+77021230003', 5, '2025-09-10', 'active'),
('Ruslan Kim',        '+77021230004', 3, '2026-01-12', 'active'),
('Dana Abdrakhman',   '+77021230005', 4, '2026-03-20', 'active'),
('Askar Tolegen',     '+77021230006', NULL, '2024-11-05', 'inactive');

INSERT INTO delivery_prices (zone_id, delivery_type, base_price, price_per_km) VALUES
(1,'standard', 500, 100), (1,'express',  900, 150),
(2,'standard', 600, 110), (2,'express', 1000, 160),
(3,'standard', 700, 120), (3,'express', 1100, 170),
(4,'standard', 800, 130), (4,'express', 1300, 180);

INSERT INTO orders (customer_id, address_id, delivery_type, order_date, total_amount, status) VALUES
(1, 1, 'standard', '2026-11-02 10:00', 12000, 'delivered'),
(2, 2, 'express',  '2026-11-02 11:55', 35000, 'delivered'),
(3, 3, 'standard', '2026-11-03 09:10',  8500, 'delivered'),
(4, 4, 'express',  '2026-11-03 13:55', 52000, 'delivered'),
(5, 5, 'standard', '2026-11-04 10:50', 15000, 'delivered'),
(1, 1, 'express',  '2026-11-05 15:55', 27000, 'delivered'),
(6, 6, 'standard', '2026-11-06 10:25',  9800, 'delivered'),
(7, 7, 'standard', '2026-11-07 12:55', 18000, 'delivered'),
(2, 2, 'express',  '2026-11-28 17:55', 21000, 'in_transit'),
(8, 8, 'express',  '2026-11-29 08:55', 64000, 'delivered'),
(3, 3, 'standard', '2026-11-30 19:00',  6500, 'new'),
(5, 5, 'standard', '2026-11-30 20:10',  4300, 'cancelled');

INSERT INTO deliveries (order_id, courier_id, price_id, distance_km, delivery_fee, assigned_at, expected_at, delivered_at, current_status) VALUES
(1, 1, 1,  3.2,  820, '2026-11-02 10:05', '2026-11-02 11:30', '2026-11-02 11:10', 'delivered'),
(2, 2, 4,  5.0, 1800, '2026-11-02 12:00', '2026-11-02 12:45', '2026-11-02 12:38', 'delivered'),
(3, 1, 1,  2.1,  710, '2026-11-03 09:15', '2026-11-03 10:30', '2026-11-03 10:05', 'delivered'),
(4, 3, 6,  8.4, 2528, '2026-11-03 14:00', '2026-11-03 15:00', '2026-11-03 15:25', 'delivered'),
(5, 4, 7, 12.0, 2360, '2026-11-04 11:00', '2026-11-04 13:00', '2026-11-04 12:40', 'delivered'),
(6, 1, 2,  4.0, 1500, '2026-11-05 16:00', '2026-11-05 16:50', '2026-11-05 16:35', 'delivered'),
(7, 5, 3,  6.5, 1315, '2026-11-06 10:30', '2026-11-06 12:00', '2026-11-06 11:45', 'delivered'),
(8, 3, 5,  9.0, 1780, '2026-11-07 13:00', '2026-11-07 14:30', '2026-11-07 15:10', 'delivered'),
(9, 2, 4,  5.5, 1880, '2026-11-28 18:00', '2026-11-28 18:50', NULL,                'in_transit'),
(10,4, 8, 14.0, 3820, '2026-11-29 09:00', '2026-11-29 10:30', '2026-11-29 11:05', 'delivered');

INSERT INTO delivery_status_history (delivery_id, status, changed_at)
SELECT delivery_id, 'assigned', assigned_at FROM deliveries;
INSERT INTO delivery_status_history (delivery_id, status, changed_at)
SELECT delivery_id, 'picked_up', assigned_at + INTERVAL '15 minutes' FROM deliveries;
INSERT INTO delivery_status_history (delivery_id, status, changed_at)
SELECT delivery_id, 'in_transit', assigned_at + INTERVAL '25 minutes' FROM deliveries;
INSERT INTO delivery_status_history (delivery_id, status, changed_at)
SELECT delivery_id, 'delivered', delivered_at FROM deliveries WHERE delivered_at IS NOT NULL;

INSERT INTO payments (order_id, amount, method, status, paid_at) VALUES
(1, 12820, 'card',  'paid',    '2026-11-02 10:00'),
(2, 36800, 'kaspi', 'paid',    '2026-11-02 11:56'),
(3,  9210, 'cash',  'paid',    '2026-11-03 10:05'),
(4, 54528, 'card',  'paid',    '2026-11-03 13:56'),
(5, 17360, 'kaspi', 'paid',    '2026-11-04 10:51'),
(6, 28500, 'card',  'paid',    '2026-11-05 15:56'),
(7, 11115, 'cash',  'paid',    '2026-11-06 11:45'),
(8, 19780, 'kaspi', 'paid',    '2026-11-07 12:56'),
(9, 22880, 'cash',  'pending', NULL),
(10,67820, 'card',  'paid',    '2026-11-29 08:56'),
(12, 4300, 'card',  'refunded','2026-11-30 20:12');

INSERT INTO courier_shifts (courier_id, zone_id, shift_start, shift_end) VALUES
(1, 1, '2026-11-02 09:00', '2026-11-02 18:00'),
(2, 2, '2026-11-02 10:00', '2026-11-02 19:00'),
(1, 1, '2026-11-03 09:00', '2026-11-03 18:00'),
(3, 3, '2026-11-03 12:00', '2026-11-03 21:00'),
(4, 4, '2026-11-04 08:00', '2026-11-04 17:00'),
(5, 2, '2026-11-06 09:00', '2026-11-06 17:00'),
(3, 3, '2026-11-07 12:00', '2026-11-07 21:00'),
(2, 2, '2026-11-28 12:00', '2026-11-28 22:00'),
(4, 4, '2026-11-29 08:00', '2026-11-29 17:00');

INSERT INTO customer_feedback (delivery_id, customer_id, rating, comment, created_at) VALUES
(1, 1, 5, 'Fast and polite',             '2026-11-02 11:20'),
(2, 2, 5, 'Express was really express',  '2026-11-02 12:45'),
(3, 3, 4, 'Good',                        '2026-11-03 10:15'),
(4, 4, 2, 'Courier was late',            '2026-11-03 15:40'),
(5, 5, 5, 'Perfect',                     '2026-11-04 12:50'),
(6, 1, 4, 'Ok',                          '2026-11-05 16:45'),
(7, 6, 5, 'Great service',               '2026-11-06 11:55'),
(8, 7, 3, 'A bit late',                  '2026-11-07 15:20'),
(10,8, 2, 'Very late for express',       '2026-11-29 11:20');

INSERT INTO delivery_issues (delivery_id, issue_type, description, reported_at, resolved) VALUES
(4,  'late',     'Traffic jam on Rayymbek Ave',         '2026-11-03 15:00', TRUE),
(8,  'late',     'Courier vehicle breakdown',           '2026-11-07 14:35', TRUE),
(10, 'late',     'Wrong gate, courier searched',        '2026-11-29 10:35', TRUE),
(6,  'no_answer','Customer did not pick up the phone',  '2026-11-05 16:20', TRUE);
