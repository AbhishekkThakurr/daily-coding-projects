-- Hotel Bookings Analysis
-- A self-contained practice script: three small tables (guests, rooms,
-- bookings) plus queries that answer real hotel questions.
--
-- Run it in MySQL:
--   mysql -u root -p < hotel-bookings.sql
-- Or in SQLite (this file uses only standard SQL, so it works there too):
--   sqlite3 :memory: < hotel-bookings.sql
--
-- Expected results are shown in comments under each query.

DROP TABLE IF EXISTS bookings;
DROP TABLE IF EXISTS rooms;
DROP TABLE IF EXISTS guests;

CREATE TABLE guests (
    guest_id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    city TEXT NOT NULL
);

CREATE TABLE rooms (
    room_id INTEGER PRIMARY KEY,
    room_type TEXT NOT NULL,
    price_per_night INTEGER NOT NULL
);

CREATE TABLE bookings (
    booking_id INTEGER PRIMARY KEY,
    guest_id INTEGER NOT NULL,
    room_id INTEGER NOT NULL,
    nights INTEGER NOT NULL,
    FOREIGN KEY (guest_id) REFERENCES guests (guest_id),
    FOREIGN KEY (room_id) REFERENCES rooms (room_id)
);

INSERT INTO guests (guest_id, name, city) VALUES
    (1, 'Aarav', 'Panipat'),
    (2, 'Ishita', 'Delhi'),
    (3, 'Priya', 'Rohtak'),
    (4, 'Rahul', 'Karnal');

INSERT INTO rooms (room_id, room_type, price_per_night) VALUES
    (101, 'Single', 1500),
    (102, 'Double', 2500),
    (103, 'Deluxe', 4500),
    (104, 'Suite', 8000),
    (105, 'Single', 1500);

INSERT INTO bookings (booking_id, guest_id, room_id, nights) VALUES
    (1, 1, 102, 3),
    (2, 2, 104, 2),
    (3, 3, 101, 4),
    (4, 1, 103, 2),
    (5, 2, 102, 3),
    (6, 3, 103, 1),
    (7, 1, 101, 2);

-- Q1: Total revenue from all bookings (nights x price per night).
SELECT SUM(b.nights * r.price_per_night) AS total_revenue
FROM bookings b
JOIN rooms r ON b.room_id = r.room_id;
-- Expected: 53500

-- Q2: Total amount spent by each guest, biggest spender first.
-- Guests with no booking do not appear.
SELECT g.name, SUM(b.nights * r.price_per_night) AS total_spent
FROM guests g
JOIN bookings b ON g.guest_id = b.guest_id
JOIN rooms r ON b.room_id = r.room_id
GROUP BY g.name
ORDER BY total_spent DESC;
-- Expected (biggest spender first):
-- Ishita | 23500
-- Aarav  | 19500
-- Priya  | 10500

-- Q3: Rooms that have never been booked (LEFT JOIN finds the missing rows).
SELECT r.room_id, r.room_type, r.price_per_night
FROM rooms r
LEFT JOIN bookings b ON r.room_id = b.room_id
WHERE b.booking_id IS NULL;
-- Expected: 105 | Single | 1500

-- Q4: Guests who stayed 5 or more nights in total (GROUP BY + HAVING).
SELECT g.name, SUM(b.nights) AS total_nights
FROM guests g
JOIN bookings b ON g.guest_id = b.guest_id
GROUP BY g.name
HAVING SUM(b.nights) >= 5
ORDER BY total_nights DESC, g.name;
-- Expected:
-- Aarav  | 7
-- Ishita | 5
-- Priya  | 5

-- Q5: Label every booking as LUXURY (price per night >= 5000) or STANDARD
-- using CASE, with the booking amount alongside.
SELECT b.booking_id, g.name, r.room_type, r.price_per_night, b.nights,
       b.nights * r.price_per_night AS amount,
       CASE
           WHEN r.price_per_night >= 5000 THEN 'LUXURY'
           ELSE 'STANDARD'
       END AS booking_class
FROM bookings b
JOIN guests g ON b.guest_id = g.guest_id
JOIN rooms r ON b.room_id = r.room_id
ORDER BY b.booking_id;
-- Expected:
-- 1 | Aarav  | Double | 2500 | 3 | 7500  | STANDARD
-- 2 | Ishita | Suite  | 8000 | 2 | 16000 | LUXURY
-- 3 | Priya  | Single | 1500 | 4 | 6000  | STANDARD
-- 4 | Aarav  | Deluxe | 4500 | 2 | 9000  | STANDARD
-- 5 | Ishita | Double | 2500 | 3 | 7500  | STANDARD
-- 6 | Priya  | Deluxe | 4500 | 1 | 4500  | STANDARD
-- 7 | Aarav  | Single | 1500 | 2 | 3000  | STANDARD

-- Q6: How many times was each room type booked?
SELECT r.room_type, COUNT(*) AS times_booked
FROM bookings b
JOIN rooms r ON b.room_id = r.room_id
GROUP BY r.room_type
ORDER BY times_booked DESC, r.room_type;
-- Expected:
-- Deluxe | 2
-- Double | 2
-- Single | 2
-- Suite  | 1
