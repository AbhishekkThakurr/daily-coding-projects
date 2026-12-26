# Pharmacy Inventory Analysis — SQL

A self-contained practice script for a small pharmacy: suppliers, medicines
(with stock and reorder levels) and sales. Six analysis queries cover
reorder alerts, inventory value, sales revenue and dead stock.

## Concepts

- 3-table schema with primary/foreign keys (`suppliers`, `medicines`, `sales`)
- `JOIN` and `LEFT JOIN` anti-join (medicines never sold)
- `GROUP BY` with `SUM` / `AVG` / `COUNT`, filtered by `HAVING`
- Scalar subquery (medicines priced above the average price)
- Expected result written in comments above every query

## How to run

```bash
sqlite3 :memory: < pharmacy_inventory.sql
```

The same script also runs in MySQL (standard SQL only).

## Sample run (first query — reorder alerts)

```text
Azithromycin 500mg|10|20|HealthCare Distributors
Cetirizine 10mg|15|25|HealthCare Distributors
Ibuprofen 400mg|30|40|MediSupply Ltd
```

These three medicines are at or below their reorder level, so the pharmacy
knows exactly what to order and from which supplier.
