# Car Rentals Analysis (SQL)

A self-contained practice script over three tables — `customers`, `cars`, and `rentals` (one row per rental, with `days` and the car's `daily_rate`) — with sample data and seven analysis queries, each with its expected result in comments.

## Concepts

- `JOIN` across `rentals` → `customers` / `cars`, computed column `days * daily_rate`
- `GROUP BY` customer and category with `SUM` for spend and revenue
- Anti-join (`LEFT JOIN ... WHERE ... IS NULL`) for never-rented cars and customers who never rented
- `GROUP BY` + `HAVING COUNT(*) > 1` for repeat customers
- Scalar subquery with `AVG` for rentals costing more than average

## How to run

Works in MySQL and SQLite (plain standard SQL, no vendor functions):

```bash
sqlite3 rentals.db < car_rentals.sql
# or, in MySQL:
mysql -u root -p < car_rentals.sql
```

## Sample results

Verified by running the script in SQLite:

```text
Q2 total spent:     Aarav 16500, Ishita 13500, Priya 13500, Rahul 8000
Q3 revenue:         SUV 34500, Hatchback 12000, Sedan 5000
Q4 never rented:    Thar
Q5 never rented:    Karan
Q6 repeat renters:  Aarav 2, Ishita 2, Rahul 2
Q7 above average:   Priya Innova 13500, Aarav Creta 12000, Ishita Swift 7500
```
