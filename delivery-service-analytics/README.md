# 🚚 Delivery Service Management System

**Case 07 · Қалалық курьерлік және экспресс жеткізу логистикасы**

SQL-негізіндегі жеткізу қызметін басқару жүйесі: тапсырыс қабылдау, курьер тағайындау, GPS-аймақ бойынша баға есептеу, жеткізу статусын жаңарту және рейтинг жинау.

## 📁 Құрылым
```
delivery-service-analytics/
├── README.md
├── docs/            project_brief.md, database_documentation.md
├── database/        01_create_tables.sql · 02_insert_data.sql · 03_constraints.sql
├── queries/         01…06 (basic → filtering → aggregation → joins → case/update/delete → business analysis)
├── results/         analysis_summary.md, query_results/
└── presentation/
```

## 🗄️ Міндетті кестелер (13)
`customers` · `customer_addresses` · `couriers` · `vehicles` · `delivery_zones` · `orders` · `deliveries` · `delivery_status_history` · `delivery_prices` · `payments` · `courier_shifts` · `customer_feedback` · `delivery_issues`

## 🔗 ERD
```mermaid
erDiagram
  customers ||--o{ customer_addresses : has
  delivery_zones ||--o{ customer_addresses : contains
  delivery_zones ||--o{ delivery_prices : priced_by
  delivery_zones ||--o{ courier_shifts : covered_in
  customers ||--o{ orders : places
  customer_addresses ||--o{ orders : delivered_to
  orders ||--o| deliveries : fulfilled_by
  orders ||--o{ payments : paid_by
  couriers ||--o{ deliveries : performs
  couriers ||--o{ courier_shifts : works
  vehicles ||--o{ couriers : used_by
  delivery_prices ||--o{ deliveries : tariff
  deliveries ||--o{ delivery_status_history : tracked_in
  deliveries ||--o| customer_feedback : rated_by
  deliveries ||--o{ delivery_issues : has
```

## ▶️ Іске қосу (PostgreSQL)
```bash
createdb delivery_db
psql delivery_db -f database/01_create_tables.sql
psql delivery_db -f database/02_insert_data.sql
psql delivery_db -f database/03_constraints.sql
psql delivery_db -f queries/06_business_analysis.sql
```

## 📊 Аналитика
Орташа жеткізу уақыты · Ең белсенді курьерлер · Кешіктірілген тапсырыстар пайызы · Аймақтық сұраныс — `queries/06_business_analysis.sql`, нәтижесі `results/analysis_summary.md`.
