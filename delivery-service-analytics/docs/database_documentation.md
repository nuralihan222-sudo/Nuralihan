# Дерекқор құжаттамасы

| Кесте | Мақсаты | Негізгі байланыстар |
|---|---|---|
| customers | Тұтынушылар | — |
| customer_addresses | Мекенжайлар, координаттар | customers, delivery_zones |
| delivery_zones | GPS-аймақтар (центр + радиус) | — |
| vehicles | Көліктер | — |
| couriers | Курьерлер | vehicles |
| orders | Тапсырыстар (standard / express) | customers, customer_addresses |
| delivery_prices | Аймақ × түр бойынша тариф | delivery_zones |
| deliveries | Жеткізу: курьер, қашықтық, баға, уақыт | orders, couriers, delivery_prices |
| delivery_status_history | Статус тарихы | deliveries |
| payments | Төлемдер | orders |
| courier_shifts | Курьер ауысымдары | couriers, delivery_zones |
| customer_feedback | Рейтинг 1–5 және пікір | deliveries, customers |
| delivery_issues | Жеткізу мәселелері | deliveries |

## Баға формуласы
`delivery_fee = base_price + distance_km × price_per_km` (тариф `zone_id` + `delivery_type` бойынша).

## Кешігу
`delivered_at > expected_at` болса, жеткізу кешіккен деп саналады.

## Шектеулер
PK/FK/UNIQUE/NOT NULL — `01_create_tables.sql`; CHECK және индекстер — `03_constraints.sql`.
