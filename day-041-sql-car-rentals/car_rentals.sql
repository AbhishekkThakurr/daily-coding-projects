-- Car Rentals Analysis (SQL)
-- Self-contained practice script: schema + sample data + analysis queries.
-- Works in MySQL and SQLite (plain standard SQL, no vendor functions).
-- Dates are ISO text (YYYY-MM-DD) so they sort and compare correctly.

DROP TABLE IF EXISTS rentals;
DROP TABLE IF EXISTS cars;
DROP TABLE IF EXISTS customers;

CREATE TABLE customers (
    customer_id INTEGER PRIMARY KEY,
    name        VARCHAR(50) NOT NULL,
    city        VARCHAR(50) NOT NULL
);

CREATE TABLE cars (
    car_id       INTEGER PRIMARY KEY,
    model        VARCHAR(50) NOT NULL,
    category     VARCHAR(30) NOT NULL,
    daily_rate   INTEGER NOT NULL
);

CREATE TABLE rentals (
    rental_id   INTEGER PRIMARY KEY,
    customer_id INTEGER NOT NULL,
    car_id      INTEGER NOT NULL,
    start_date  VARCHAR(10) NOT NULL,
    days        INTEGER NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers (customer_id),
    FOREIGN KEY (car_id) REFERENCES cars (car_id)
);

INSERT INTO customers VALUES
    (1, 'Aarav',  'Panipat'),
    (2, 'Ishita', 'Delhi'),
    (3, 'Rahul',  'Panipat'),
    (4, 'Priya',  'Chandigarh'),
    (5, 'Karan',  'Delhi');

INSERT INTO cars VALUES
    (1, 'Swift',   'Hatchback', 1500),
    (2, 'Creta',   'SUV',       3000),
    (3, 'Innova',  'SUV',       4500),
    (4, 'City',    'Sedan',     2500),
    (5, 'Thar',    'SUV',       4000);

-- Karan (5) has no rentals; Thar (5) is never rented.
INSERT INTO rentals VALUES
    (1, 1, 1, '2026-12-01', 3),
    (2, 2, 2, '2026-12-02', 2),
    (3, 1, 2, '2026-12-05', 4),
    (4, 3, 4, '2026-12-06', 2),
    (5, 4, 3, '2026-12-07', 3),
    (6, 2, 1, '2026-12-10', 5),
    (7, 3, 2, '2026-12-12', 1);

-- Q1: Every rental with customer, car and total cost (days * daily_rate).
-- Expected: 7 rows; e.g. rental 1 Aarav Swift 4500, rental 5 Priya Innova 13500.
SELECT r.rental_id, c.name AS customer, ca.model, r.start_date, r.days,
       r.days * ca.daily_rate AS total_cost
FROM rentals r
JOIN customers c  ON c.customer_id = r.customer_id
JOIN cars ca      ON ca.car_id = r.car_id
ORDER BY r.rental_id;

-- Q2: Total spent per customer, highest first (only customers who rented).
-- Expected (DESC): Aarav 16500, Ishita 13500, Priya 13500, Rahul 8000.
SELECT c.name, COUNT(*) AS rentals, SUM(r.days * ca.daily_rate) AS total_spent
FROM rentals r
JOIN customers c ON c.customer_id = r.customer_id
JOIN cars ca     ON ca.car_id = r.car_id
GROUP BY c.customer_id, c.name
ORDER BY total_spent DESC, c.name;

-- Q3: Revenue per car category.
-- Expected: SUV 34500, Hatchback 12000, Sedan 5000.
SELECT ca.category, COUNT(*) AS rentals, SUM(r.days * ca.daily_rate) AS revenue
FROM rentals r
JOIN cars ca ON ca.car_id = r.car_id
GROUP BY ca.category
ORDER BY revenue DESC;

-- Q4: Cars that were never rented (anti-join).
-- Expected: Thar.
SELECT ca.model, ca.category
FROM cars ca
LEFT JOIN rentals r ON r.car_id = ca.car_id
WHERE r.rental_id IS NULL;

-- Q5: Customers who never rented (anti-join).
-- Expected: Karan.
SELECT c.name, c.city
FROM customers c
LEFT JOIN rentals r ON r.customer_id = c.customer_id
WHERE r.rental_id IS NULL;

-- Q6: Customers with more than one rental (GROUP BY + HAVING).
-- Expected: Aarav 2, Ishita 2, Rahul 2.
SELECT c.name, COUNT(*) AS rentals
FROM rentals r
JOIN customers c ON c.customer_id = r.customer_id
GROUP BY c.customer_id, c.name
HAVING COUNT(*) > 1
ORDER BY c.name;

-- Q7: Rentals costing more than the average rental cost.
-- Average cost = 51500 / 7 = 7357.14...
-- Expected: rental 3 (12000), rental 5 (13500), rental 6 (7500).
SELECT r.rental_id, c.name AS customer, ca.model, r.days * ca.daily_rate AS total_cost
FROM rentals r
JOIN customers c ON c.customer_id = r.customer_id
JOIN cars ca     ON ca.car_id = r.car_id
WHERE r.days * ca.daily_rate > (
    SELECT AVG(r2.days * ca2.daily_rate)
    FROM rentals r2
    JOIN cars ca2 ON ca2.car_id = r2.car_id
)
ORDER BY total_cost DESC;
