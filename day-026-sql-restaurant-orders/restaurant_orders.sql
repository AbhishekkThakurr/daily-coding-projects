-- Restaurant Orders Analysis
-- Run: sqlite3 :memory: < restaurant_orders.sql
--      (or paste into any MySQL/PostgreSQL client; syntax is standard SQL)

-- Schema -------------------------------------------------------------------

CREATE TABLE restaurants (
    restaurant_id INTEGER PRIMARY KEY,
    name          TEXT NOT NULL,
    city          TEXT NOT NULL
);

CREATE TABLE menu_items (
    item_id       INTEGER PRIMARY KEY,
    restaurant_id INTEGER NOT NULL,
    name          TEXT NOT NULL,
    category      TEXT NOT NULL,
    price         INTEGER NOT NULL,
    FOREIGN KEY (restaurant_id) REFERENCES restaurants (restaurant_id)
);

CREATE TABLE orders (
    order_id      INTEGER PRIMARY KEY,
    restaurant_id INTEGER NOT NULL,
    customer_name TEXT NOT NULL,
    order_time    TEXT NOT NULL,   -- 'YYYY-MM-DD HH:MM:SS'
    status        TEXT NOT NULL,   -- 'delivered' or 'cancelled'
    FOREIGN KEY (restaurant_id) REFERENCES restaurants (restaurant_id)
);

CREATE TABLE order_items (
    order_item_id INTEGER PRIMARY KEY,
    order_id      INTEGER NOT NULL,
    item_id       INTEGER NOT NULL,
    quantity      INTEGER NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders (order_id),
    FOREIGN KEY (item_id)  REFERENCES menu_items (item_id)
);

-- Sample data ---------------------------------------------------------------

INSERT INTO restaurants VALUES
    (1, 'The Spice Route', 'Panipat'),
    (2, 'Burger Barn',     'Panipat');

INSERT INTO menu_items VALUES
    (1, 1, 'Butter Chicken', 'Main Course',  320),
    (2, 1, 'Paneer Tikka',   'Starter',      220),
    (3, 1, 'Veg Biryani',    'Main Course',  250),
    (4, 1, 'Masala Dosa',    'South Indian', 120),
    (5, 2, 'Classic Burger', 'Burger',       180),
    (6, 2, 'Cheese Fries',   'Sides',        110),
    (7, 1, 'Gulab Jamun',    'Dessert',       90);  -- never ordered (see Q7)

INSERT INTO orders VALUES
    (1, 1, 'Aarav',  '2026-12-01 12:30:00', 'delivered'),
    (2, 1, 'Ishita', '2026-12-01 13:15:00', 'delivered'),
    (3, 1, 'Aarav',  '2026-12-02 19:45:00', 'delivered'),
    (4, 1, 'Priya',  '2026-12-02 20:10:00', 'cancelled'),
    (5, 2, 'Rohan',  '2026-12-03 12:05:00', 'delivered'),
    (6, 2, 'Ishita', '2026-12-03 13:40:00', 'delivered'),
    (7, 1, 'Rohan',  '2026-12-04 12:50:00', 'delivered'),
    (8, 2, 'Meera',  '2026-12-04 21:00:00', 'delivered');

INSERT INTO order_items VALUES
    (1,  1, 1, 2),  -- Butter Chicken x2  = 640
    (2,  1, 2, 1),  -- Paneer Tikka x1    = 220   (order 1 total: 860)
    (3,  2, 3, 1),  -- Veg Biryani x1     = 250
    (4,  2, 4, 2),  -- Masala Dosa x2     = 240   (order 2 total: 490)
    (5,  3, 1, 1),  -- Butter Chicken x1  = 320
    (6,  3, 4, 1),  -- Masala Dosa x1     = 120   (order 3 total: 440)
    (7,  4, 3, 2),  -- Veg Biryani x2     = 500   (CANCELLED - excluded)
    (8,  5, 5, 2),  -- Classic Burger x2  = 360
    (9,  5, 6, 1),  -- Cheese Fries x1    = 110   (order 5 total: 470)
    (10, 6, 5, 1),  -- Classic Burger x1  = 180
    (11, 6, 6, 2),  -- Cheese Fries x2    = 220   (order 6 total: 400)
    (12, 7, 2, 2),  -- Paneer Tikka x2    = 440
    (13, 7, 3, 1),  -- Veg Biryani x1     = 250   (order 7 total: 690)
    (14, 8, 5, 3),  -- Classic Burger x3  = 540
    (15, 8, 6, 1);  -- Cheese Fries x1    = 110   (order 8 total: 650)

-- Delivered revenue check: 860 + 490 + 440 + 470 + 400 + 690 + 650 = 4000

-- Q1: Revenue per restaurant (delivered orders only) ------------------------
SELECT r.name AS restaurant,
       SUM(m.price * oi.quantity) AS revenue
FROM restaurants r
JOIN orders o       ON o.restaurant_id = r.restaurant_id
JOIN order_items oi ON oi.order_id = o.order_id
JOIN menu_items m   ON m.item_id = oi.item_id
WHERE o.status = 'delivered'
GROUP BY r.name
ORDER BY revenue DESC;
-- Expected:
-- The Spice Route | 2480
-- Burger Barn     | 1520

-- Q2: Revenue per menu category (delivered orders only) ---------------------
SELECT m.category AS category,
       SUM(m.price * oi.quantity) AS revenue
FROM orders o
JOIN order_items oi ON oi.order_id = o.order_id
JOIN menu_items m   ON m.item_id = oi.item_id
WHERE o.status = 'delivered'
GROUP BY m.category
ORDER BY revenue DESC;
-- Expected:
-- Main Course  | 1460
-- Burger       | 1080
-- Starter      |  660
-- Sides        |  440
-- South Indian |  360

-- Q3: Top-selling dishes by quantity (delivered orders only) ----------------
SELECT m.name AS dish,
       SUM(oi.quantity) AS qty_sold,
       SUM(m.price * oi.quantity) AS revenue
FROM orders o
JOIN order_items oi ON oi.order_id = o.order_id
JOIN menu_items m   ON m.item_id = oi.item_id
WHERE o.status = 'delivered'
GROUP BY m.name
ORDER BY qty_sold DESC;
-- Expected top row: Classic Burger | 6 | 1080
-- Then Cheese Fries 4, then a three-way tie at 3 (Butter Chicken,
-- Paneer Tikka, Masala Dosa — order among ties is not guaranteed),
-- then Veg Biryani 2

-- Q4: Average bill value of a delivered order -------------------------------
SELECT ROUND(AVG(order_total), 2) AS avg_bill
FROM (
    SELECT SUM(m.price * oi.quantity) AS order_total
    FROM orders o
    JOIN order_items oi ON oi.order_id = o.order_id
    JOIN menu_items m   ON m.item_id = oi.item_id
    WHERE o.status = 'delivered'
    GROUP BY o.order_id
) AS bills;
-- Expected: 571.43  (4000 / 7 delivered orders)

-- Q5: Repeat customers (more than one delivered order) ----------------------
SELECT customer_name,
       COUNT(*) AS delivered_orders
FROM orders
WHERE status = 'delivered'
GROUP BY customer_name
HAVING COUNT(*) > 1
ORDER BY delivered_orders DESC, customer_name;
-- Expected:
-- Aarav  | 2
-- Ishita | 2
-- Rohan  | 2
-- (Priya ordered once but it was cancelled, so she does not appear.)

-- Q6: Busiest hour of the day (delivered orders only) -----------------------
SELECT CAST(SUBSTR(order_time, 12, 2) AS INTEGER) AS hour_of_day,
       COUNT(*) AS orders_placed
FROM orders
WHERE status = 'delivered'
GROUP BY hour_of_day
ORDER BY orders_placed DESC;
-- Expected top row: 12 | 3
-- (13:00 has 2 orders; 19:00 and 21:00 have 1 each.)

-- Q7: Menu items that were never ordered ------------------------------------
SELECT m.name, m.category, m.price
FROM menu_items m
LEFT JOIN order_items oi ON oi.item_id = m.item_id
WHERE oi.item_id IS NULL;
-- Expected: Gulab Jamun | Dessert | 90
