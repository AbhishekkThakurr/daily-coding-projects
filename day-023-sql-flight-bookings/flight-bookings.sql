-- Flight Bookings Analysis (SQL)
-- A small self-contained practice script: it builds three tables
-- (flights, passengers, bookings), fills them with sample data and
-- then answers booking questions with JOINs, GROUP BY / HAVING and
-- CASE. Run the whole file in any SQL client (MySQL, PostgreSQL,
-- SQLite) — every query shows its expected result in the comment
-- above it, so you can check your own output against it.

CREATE TABLE flights (
    flight_id   INT PRIMARY KEY,
    flight_no   VARCHAR(10),
    airline     VARCHAR(50),
    source_city VARCHAR(50),
    dest_city   VARCHAR(50),
    base_fare   DECIMAL(10, 2)
);

CREATE TABLE passengers (
    passenger_id INT PRIMARY KEY,
    name         VARCHAR(50),
    city         VARCHAR(50)
);

CREATE TABLE bookings (
    booking_id   INT PRIMARY KEY,
    flight_id    INT REFERENCES flights(flight_id),
    passenger_id INT REFERENCES passengers(passenger_id),
    seat_class   VARCHAR(20),
    fare_paid    DECIMAL(10, 2)
);

INSERT INTO flights VALUES
(1, 'AI101', 'Air India', 'Delhi',     'Mumbai',    4500.00),
(2, 'AI202', 'Air India', 'Delhi',     'Bangalore', 6200.00),
(3, '6E301', 'IndiGo',    'Mumbai',    'Delhi',     4100.00),
(4, '6E402', 'IndiGo',    'Bangalore', 'Chennai',   2800.00),
(5, 'SG501', 'SpiceJet',  'Delhi',     'Kolkata',   5300.00);

INSERT INTO passengers VALUES
(1, 'Aarav Sharma', 'Delhi'),
(2, 'Ishita Verma', 'Mumbai'),
(3, 'Rahul Singh',  'Delhi'),
(4, 'Priya Nair',   'Bangalore'),
(5, 'Karan Mehta',  'Chennai'),
(6, 'Sneha Gupta',  'Kolkata');

INSERT INTO bookings VALUES
(1, 1, 1, 'Economy',  4500.00),
(2, 1, 2, 'Business', 9200.00),
(3, 2, 1, 'Economy',  6200.00),
(4, 2, 3, 'Economy',  6200.00),
(5, 3, 2, 'Economy',  4100.00),
(6, 4, 4, 'Economy',  2800.00),
(7, 4, 5, 'Business', 5600.00),
(8, 5, 6, 'Economy',  5300.00),
(9, 5, 1, 'Business', 10800.00);

-- Q1. Every booking with the passenger name, flight number and route.
-- Expected (9 rows): booking 1 Aarav Sharma AI101 Delhi -> Mumbai,
-- booking 2 Ishita Verma AI101 Delhi -> Mumbai, ... booking 9
-- Aarav Sharma SG501 Delhi -> Kolkata.
SELECT b.booking_id, p.name, f.flight_no, f.source_city, f.dest_city,
       b.seat_class, b.fare_paid
FROM bookings b
JOIN passengers p ON b.passenger_id = p.passenger_id
JOIN flights f    ON b.flight_id = f.flight_id
ORDER BY b.booking_id;

-- Q2. How many bookings does each flight have, and what did it earn?
-- Expected: AI101 -> 2 bookings, 13700.00, AI202 -> 2, 12400.00,
-- 6E301 -> 1, 4100.00, 6E402 -> 2, 8400.00, SG501 -> 2, 16100.00.
SELECT f.flight_no, COUNT(*) AS total_bookings, SUM(b.fare_paid) AS revenue
FROM bookings b
JOIN flights f ON b.flight_id = f.flight_id
GROUP BY f.flight_no
ORDER BY revenue DESC;

-- Q3. Which passengers booked more than one flight? (GROUP BY + HAVING)
-- Expected: Aarav Sharma -> 3 bookings, Ishita Verma -> 2 bookings.
SELECT p.name, COUNT(*) AS bookings_made
FROM bookings b
JOIN passengers p ON b.passenger_id = p.passenger_id
GROUP BY p.name
HAVING COUNT(*) > 1
ORDER BY bookings_made DESC;

-- Q4. Tag every booking by how much was paid, using CASE.
-- Expected: bookings 2 (9200) and 9 (10800) are 'Premium',
-- bookings 3, 4, 7, 8 (5000-8999) are 'Standard', the rest 'Budget'.
SELECT b.booking_id, b.fare_paid,
       CASE
           WHEN b.fare_paid >= 9000 THEN 'Premium'
           WHEN b.fare_paid >= 5000 THEN 'Standard'
           ELSE 'Budget'
       END AS fare_tier
FROM bookings b
ORDER BY b.booking_id;

-- Q5. Passengers who never booked anything (LEFT JOIN + IS NULL).
-- Expected: no rows — every passenger has at least one booking.
-- (Try adding a 7th passenger with no booking and re-run to see it work.)
SELECT p.name
FROM passengers p
LEFT JOIN bookings b ON p.passenger_id = b.passenger_id
WHERE b.booking_id IS NULL;

-- Q6. Average fare paid per airline.
-- Expected: Air India -> 6525.00 (4 bookings), IndiGo -> 4166.67
-- (3 bookings), SpiceJet -> 8050.00 (2 bookings).
SELECT f.airline, ROUND(AVG(b.fare_paid), 2) AS avg_fare
FROM bookings b
JOIN flights f ON b.flight_id = f.flight_id
GROUP BY f.airline
ORDER BY avg_fare DESC;
