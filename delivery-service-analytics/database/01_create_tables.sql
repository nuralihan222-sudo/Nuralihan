-- ============================================================
-- Delivery Service Management System (Case 07)
-- СУБД: PostgreSQL 14+
-- ============================================================
DROP TABLE IF EXISTS delivery_issues, customer_feedback, courier_shifts, payments,
  delivery_status_history, deliveries, delivery_prices, orders, couriers, vehicles,
  customer_addresses, customers, delivery_zones CASCADE;

CREATE TABLE delivery_zones (
    zone_id     SERIAL PRIMARY KEY,
    zone_name   VARCHAR(60) NOT NULL UNIQUE,
    city        VARCHAR(60) NOT NULL,
    center_lat  NUMERIC(9,6),
    center_lon  NUMERIC(9,6),
    radius_km   NUMERIC(5,2) NOT NULL
);

CREATE TABLE customers (
    customer_id   SERIAL PRIMARY KEY,
    full_name     VARCHAR(100) NOT NULL,
    phone         VARCHAR(20)  NOT NULL UNIQUE,
    email         VARCHAR(100) UNIQUE,
    registered_at TIMESTAMP    NOT NULL DEFAULT NOW()
);

CREATE TABLE customer_addresses (
    address_id  SERIAL PRIMARY KEY,
    customer_id INT NOT NULL REFERENCES customers(customer_id) ON DELETE CASCADE,
    zone_id     INT NOT NULL REFERENCES delivery_zones(zone_id),
    street      VARCHAR(120) NOT NULL,
    building    VARCHAR(20)  NOT NULL,
    apartment   VARCHAR(10),
    latitude    NUMERIC(9,6),
    longitude   NUMERIC(9,6),
    is_default  BOOLEAN NOT NULL DEFAULT FALSE
);

CREATE TABLE vehicles (
    vehicle_id   SERIAL PRIMARY KEY,
    plate_number VARCHAR(15) NOT NULL UNIQUE,
    vehicle_type VARCHAR(20) NOT NULL,      -- bicycle, scooter, car, van
    capacity_kg  NUMERIC(6,1) NOT NULL
);

CREATE TABLE couriers (
    courier_id SERIAL PRIMARY KEY,
    full_name  VARCHAR(100) NOT NULL,
    phone      VARCHAR(20)  NOT NULL UNIQUE,
    vehicle_id INT REFERENCES vehicles(vehicle_id),
    hired_at   DATE NOT NULL,
    status     VARCHAR(15) NOT NULL DEFAULT 'active'   -- active / inactive
);

CREATE TABLE orders (
    order_id      SERIAL PRIMARY KEY,
    customer_id   INT NOT NULL REFERENCES customers(customer_id),
    address_id    INT NOT NULL REFERENCES customer_addresses(address_id),
    delivery_type VARCHAR(10) NOT NULL,                -- standard / express
    order_date    TIMESTAMP NOT NULL,
    total_amount  NUMERIC(12,2) NOT NULL,              -- тауар құны
    status        VARCHAR(15) NOT NULL DEFAULT 'new'   -- new/assigned/in_transit/delivered/cancelled
);

CREATE TABLE delivery_prices (
    price_id      SERIAL PRIMARY KEY,
    zone_id       INT NOT NULL REFERENCES delivery_zones(zone_id),
    delivery_type VARCHAR(10) NOT NULL,
    base_price    NUMERIC(10,2) NOT NULL,
    price_per_km  NUMERIC(10,2) NOT NULL,
    UNIQUE (zone_id, delivery_type)
);

CREATE TABLE deliveries (
    delivery_id    SERIAL PRIMARY KEY,
    order_id       INT NOT NULL UNIQUE REFERENCES orders(order_id),
    courier_id     INT NOT NULL REFERENCES couriers(courier_id),
    price_id       INT NOT NULL REFERENCES delivery_prices(price_id),
    distance_km    NUMERIC(6,2) NOT NULL,
    delivery_fee   NUMERIC(10,2) NOT NULL,
    assigned_at    TIMESTAMP NOT NULL,
    expected_at    TIMESTAMP NOT NULL,
    delivered_at   TIMESTAMP,
    current_status VARCHAR(15) NOT NULL DEFAULT 'assigned'
);

CREATE TABLE delivery_status_history (
    history_id  SERIAL PRIMARY KEY,
    delivery_id INT NOT NULL REFERENCES deliveries(delivery_id) ON DELETE CASCADE,
    status      VARCHAR(15) NOT NULL,
    changed_at  TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE payments (
    payment_id SERIAL PRIMARY KEY,
    order_id   INT NOT NULL REFERENCES orders(order_id),
    amount     NUMERIC(12,2) NOT NULL,
    method     VARCHAR(10) NOT NULL,                   -- card / cash / kaspi
    status     VARCHAR(10) NOT NULL DEFAULT 'pending', -- pending / paid / refunded
    paid_at    TIMESTAMP
);

CREATE TABLE courier_shifts (
    shift_id    SERIAL PRIMARY KEY,
    courier_id  INT NOT NULL REFERENCES couriers(courier_id),
    zone_id     INT NOT NULL REFERENCES delivery_zones(zone_id),
    shift_start TIMESTAMP NOT NULL,
    shift_end   TIMESTAMP NOT NULL
);

CREATE TABLE customer_feedback (
    feedback_id SERIAL PRIMARY KEY,
    delivery_id INT NOT NULL UNIQUE REFERENCES deliveries(delivery_id),
    customer_id INT NOT NULL REFERENCES customers(customer_id),
    rating      INT NOT NULL,
    comment     TEXT,
    created_at  TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE delivery_issues (
    issue_id    SERIAL PRIMARY KEY,
    delivery_id INT NOT NULL REFERENCES deliveries(delivery_id),
    issue_type  VARCHAR(20) NOT NULL,                  -- late / damaged / wrong_address / no_answer
    description TEXT,
    reported_at TIMESTAMP NOT NULL,
    resolved    BOOLEAN NOT NULL DEFAULT FALSE
);
