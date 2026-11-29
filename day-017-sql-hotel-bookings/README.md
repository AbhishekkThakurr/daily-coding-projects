# Hotel Bookings Analysis (SQL)

A self-contained SQL practice script built around a small hotel: three
tables (`guests`, `rooms`, `bookings`) and six queries that answer real
hotel questions.

## What it does

- Creates the three tables with primary keys and foreign keys, and fills
  them with small, readable sample data (4 guests, 5 rooms, 7 bookings).
- Answers six questions:
  1. Total revenue from all bookings (`nights × price_per_night`).
  2. Total amount spent by each guest, biggest spender first.
  3. Rooms that have never been booked.
  4. Guests who stayed 5 or more nights in total.
  5. Every booking labelled `LUXURY` or `STANDARD`, with its amount.
  6. How many times each room type was booked.
- The expected result of every query is written in comments under it, so
  you can check your own output while practising.

## Concepts used

- `CREATE TABLE` with `PRIMARY KEY` and `FOREIGN KEY`
- `JOIN` across three tables to combine guests, bookings and rooms
- `LEFT JOIN` + `IS NULL` to find rooms with no bookings
- `GROUP BY` with `SUM` / `COUNT`, and `HAVING` to filter groups
- `CASE ... WHEN ... THEN ... ELSE ... END` for labelling rows
- `ORDER BY` with a secondary sort key for stable output

## How to run

In MySQL:

```bash
mysql -u root -p < hotel-bookings.sql
```

Or in SQLite (the file uses only standard SQL):

```bash
sqlite3 :memory: < hotel-bookings.sql
```

## Sample run

```text
$ sqlite3 :memory: < hotel-bookings.sql
53500
Ishita|23500
Aarav|19500
Priya|10500
105|Single|1500
Aarav|7
Ishita|5
Priya|5
1|Aarav|Double|2500|3|7500|STANDARD
2|Ishita|Suite|8000|2|16000|LUXURY
3|Priya|Single|1500|4|6000|STANDARD
4|Aarav|Deluxe|4500|2|9000|STANDARD
5|Ishita|Double|2500|3|7500|STANDARD
6|Priya|Deluxe|4500|1|4500|STANDARD
7|Aarav|Single|1500|2|3000|STANDARD
Deluxe|2
Double|2
Single|2
Suite|1
```

(One block per query, in order Q1 to Q6.)
