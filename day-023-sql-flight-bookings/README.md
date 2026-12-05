# Flight Bookings Analysis (SQL)

A self-contained practice script built around a tiny airline
booking database: three tables — `flights`, `passengers` and
`bookings` — filled with sample data (5 flights, 6 passengers,
9 bookings), followed by six analysis queries. Every query carries
its expected result in a comment, so you can run the file and check
your own output against it.

## Concepts

- `CREATE TABLE` with primary keys and foreign-key references
- Three-table `JOIN` (bookings + passengers + flights)
- `GROUP BY` with `COUNT`, `SUM` and `AVG` aggregates
- `HAVING` to filter groups after aggregation
- `CASE` to label rows (fare tiers: Premium / Standard / Budget)
- `LEFT JOIN ... IS NULL` to find passengers with no bookings

## How to run

Open `flight-bookings.sql` in any SQL client (MySQL, PostgreSQL,
SQLite) and run the whole file top to bottom.

## Sample result (Q3 — passengers with more than one booking)

```text
name          | bookings_made
--------------+--------------
Aarav Sharma  | 3
Ishita Verma  | 2
```
