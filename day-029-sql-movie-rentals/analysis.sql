-- Movie Rentals Analysis
-- A self-contained practice script: schema + sample data + 5 analysis queries.
-- Run it with SQLite:  sqlite3 :memory: < analysis.sql
-- (or paste it into any SQLite/MySQL client; the syntax used is standard SQL.)

-- ---------------------------------------------------------------------------
-- Schema
-- ---------------------------------------------------------------------------
CREATE TABLE customers (
    customer_id INTEGER PRIMARY KEY,
    name        TEXT NOT NULL,
    city        TEXT NOT NULL,
    joined_on   TEXT NOT NULL          -- YYYY-MM-DD
);

CREATE TABLE movies (
    movie_id INTEGER PRIMARY KEY,
    title    TEXT NOT NULL,
    genre    TEXT NOT NULL,
    year     INTEGER NOT NULL
);

CREATE TABLE rentals (
    rental_id   INTEGER PRIMARY KEY,
    customer_id INTEGER NOT NULL REFERENCES customers (customer_id),
    movie_id    INTEGER NOT NULL REFERENCES movies (movie_id),
    rented_on   TEXT NOT NULL,         -- YYYY-MM-DD
    returned_on TEXT,                  -- NULL while the movie is still out
    fee         REAL NOT NULL
);

-- ---------------------------------------------------------------------------
-- Sample data
-- ---------------------------------------------------------------------------
INSERT INTO customers VALUES
    (1, 'Aarav Sharma',  'Panipat',   '2024-01-10'),
    (2, 'Ishita Verma',  'Delhi',     '2024-02-15'),
    (3, 'Rahul Mehta',   'Panipat',   '2024-03-05'),
    (4, 'Priya Nair',    'Mumbai',    '2024-04-20'),
    (5, 'Kabir Singh',   'Delhi',     '2024-05-12');

INSERT INTO movies VALUES
    (1, 'The Shawshank Redemption', 'Drama',   1994),
    (2, 'Inception',                'Sci-Fi',  2010),
    (3, '3 Idiots',                 'Comedy',  2009),
    (4, 'Interstellar',             'Sci-Fi',  2014),
    (5, 'Dangal',                   'Drama',   2016);

INSERT INTO rentals VALUES
    (1, 1, 1, '2026-11-01', '2026-11-03', 49.00),
    (2, 1, 2, '2026-11-05', '2026-11-07', 59.00),
    (3, 2, 2, '2026-11-02', '2026-11-04', 59.00),
    (4, 2, 3, '2026-11-06', NULL,          39.00),
    (5, 3, 4, '2026-11-03', '2026-11-05', 69.00),
    (6, 3, 1, '2026-11-08', NULL,          49.00),
    (7, 4, 5, '2026-11-04', '2026-11-06', 49.00),
    (8, 5, 2, '2026-11-07', '2026-11-09', 59.00),
    (9, 5, 4, '2026-11-09', NULL,          69.00),
    (10, 1, 3, '2026-11-10', NULL,         39.00);

-- ---------------------------------------------------------------------------
-- Q1: How many times has each movie been rented? (most rented first)
-- ---------------------------------------------------------------------------
SELECT m.title, COUNT(r.rental_id) AS times_rented
FROM movies m
LEFT JOIN rentals r ON r.movie_id = m.movie_id
GROUP BY m.movie_id, m.title
ORDER BY times_rented DESC, m.title;

-- Expected result:
-- title                     | times_rented
-- --------------------------|-------------
-- Inception                 | 3
-- 3 Idiots                  | 2
-- Interstellar              | 2
-- The Shawshank Redemption  | 2
-- Dangal                    | 1

-- ---------------------------------------------------------------------------
-- Q2: Total rental income per genre
-- ---------------------------------------------------------------------------
SELECT m.genre, SUM(r.fee) AS total_income, COUNT(*) AS rentals
FROM rentals r
JOIN movies m ON m.movie_id = r.movie_id
GROUP BY m.genre
ORDER BY total_income DESC;

-- Expected result:
-- genre  | total_income | rentals
-- -------|--------------|--------
-- Sci-Fi | 315.0        | 5
-- Drama  | 147.0        | 3
-- Comedy | 78.0         | 2

-- ---------------------------------------------------------------------------
-- Q3: Customers who currently have a movie out (not yet returned)
-- ---------------------------------------------------------------------------
SELECT c.name, m.title, r.rented_on
FROM rentals r
JOIN customers c ON c.customer_id = r.customer_id
JOIN movies m ON m.movie_id = r.movie_id
WHERE r.returned_on IS NULL
ORDER BY r.rented_on;

-- Expected result:
-- name         | title         | rented_on
-- -------------|---------------|----------
-- Ishita Verma | 3 Idiots      | 2026-11-06
-- Rahul Mehta  | The Shawshank | 2026-11-08
--              | Redemption    |
-- Kabir Singh  | Interstellar  | 2026-11-09
-- Aarav Sharma | 3 Idiots      | 2026-11-10

-- ---------------------------------------------------------------------------
-- Q4: Top customer by total money spent
-- ---------------------------------------------------------------------------
SELECT c.name, COUNT(r.rental_id) AS rentals, SUM(r.fee) AS total_spent
FROM rentals r
JOIN customers c ON c.customer_id = r.customer_id
GROUP BY c.customer_id, c.name
ORDER BY total_spent DESC
LIMIT 1;

-- Expected result:
-- name         | rentals | total_spent
-- -------------|---------|------------
-- Aarav Sharma | 3       | 147.0

-- ---------------------------------------------------------------------------
-- Q5: Customers who have never rented anything (LEFT JOIN anti-join)
-- ---------------------------------------------------------------------------
SELECT c.name, c.city
FROM customers c
LEFT JOIN rentals r ON r.customer_id = c.customer_id
WHERE r.rental_id IS NULL;

-- Expected result: no rows — every customer in the sample data has rented
-- at least once. (Try deleting a rental, or adding a 6th customer, to see
-- this query return a row.)
