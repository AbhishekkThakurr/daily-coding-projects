# Restaurant Orders Analysis (SQL)

A self-contained practice script for a small food-delivery dataset: two
restaurants, their menus, customer orders, and the items in each order.
Seven queries answer the questions a restaurant owner would actually ask.

## What it does

`restaurant_orders.sql` creates four tables, loads sample data, then runs:

| Query | Question it answers |
| --- | --- |
| Q1 | Revenue per restaurant (delivered orders only) |
| Q2 | Revenue per menu category |
| Q3 | Top-selling dishes by quantity sold |
| Q4 | Average bill value of a delivered order |
| Q5 | Repeat customers (more than one delivered order) |
| Q6 | Busiest hour of the day |
| Q7 | Menu items that were never ordered |

One order (order 4, Priya) is **cancelled** on purpose — every revenue
query filters it out with `WHERE status = 'delivered'`, and Q5 shows why
that matters: Priya does not count as a repeat customer.

## Concepts

- `CREATE TABLE` with `PRIMARY KEY` and `FOREIGN KEY`
- Multi-table `JOIN`s (orders → order_items → menu_items)
- `GROUP BY` with `SUM`, `COUNT`, `AVG`, and `HAVING`
- Subquery in `FROM` for the average bill (Q4)
- `LEFT JOIN ... WHERE ... IS NULL` to find never-ordered items (Q7)
- `SUBSTR` on a timestamp to extract the hour (Q6)
- Filtering before aggregation (`WHERE` runs before `GROUP BY`)

## How to run

```bash
sqlite3 :memory: < restaurant_orders.sql
```

The syntax is standard SQL, so the same file also runs in MySQL or
PostgreSQL clients.

## Sample run (expected results)

```
Q1  The Spice Route | 2480
    Burger Barn     | 1520
Q2  Main Course 1460, Burger 1080, Starter 660, Sides 440, South Indian 360
Q3  Classic Burger | 6 | 1080  (top dish; Cheese Fries next with 4)
Q4  571.43  (total delivered revenue 4000 / 7 delivered orders)
Q5  Aarav 2, Ishita 2, Rohan 2
Q6  12 | 3  (busiest hour: 12:00–13:00)
Q7  Gulab Jamun | Dessert | 90
```

Each query in the file carries its expected result in a comment, so you can
check your answer as you work through it.
