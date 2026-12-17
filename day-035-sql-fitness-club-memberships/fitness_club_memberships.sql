-- Fitness Club Memberships Analysis — Day 35
-- A small self-contained practice script: schema + sample data + queries.
-- Tables: plans (membership tiers), members, checkins (gym visits).
-- Works in MySQL and SQLite (plain standard SQL, no vendor functions).

CREATE TABLE plans (
    plan_id     INT PRIMARY KEY,
    plan_name   VARCHAR(50) NOT NULL,
    monthly_fee DECIMAL(8, 2) NOT NULL
);

CREATE TABLE members (
    member_id INT PRIMARY KEY,
    name      VARCHAR(50) NOT NULL,
    plan_id   INT NOT NULL,
    joined_on DATE NOT NULL,
    FOREIGN KEY (plan_id) REFERENCES plans (plan_id)
);

CREATE TABLE checkins (
    checkin_id INT PRIMARY KEY,
    member_id  INT NOT NULL,
    visit_date DATE NOT NULL,
    FOREIGN KEY (member_id) REFERENCES members (member_id)
);

INSERT INTO plans VALUES
    (1, 'Basic',    800.00),
    (2, 'Standard', 1200.00),
    (3, 'Premium',  2000.00);

INSERT INTO members VALUES
    (1, 'Aarav',  3, '2026-09-01'),
    (2, 'Ishita', 2, '2026-09-15'),
    (3, 'Rahul',  1, '2026-10-01'),
    (4, 'Priya',  3, '2026-10-10'),
    (5, 'Karan',  2, '2026-11-01'),
    (6, 'Sneha',  1, '2026-11-20');

-- Visits in December 2026. Sneha (member 6) has not visited yet.
INSERT INTO checkins VALUES
    (1,  1, '2026-12-01'),
    (2,  1, '2026-12-03'),
    (3,  1, '2026-12-05'),
    (4,  1, '2026-12-08'),
    (5,  2, '2026-12-02'),
    (6,  2, '2026-12-04'),
    (7,  2, '2026-12-09'),
    (8,  3, '2026-12-01'),
    (9,  4, '2026-12-02'),
    (10, 4, '2026-12-06'),
    (11, 4, '2026-12-10'),
    (12, 5, '2026-12-03'),
    (13, 5, '2026-12-07');

-- Q1: Every member with their plan name and monthly fee.
-- Expected: 6 rows; Aarav/Priya -> Premium 2000, Ishita/Karan -> Standard
-- 1200, Rahul/Sneha -> Basic 800.
SELECT m.name, p.plan_name, p.monthly_fee
FROM members m
JOIN plans p ON p.plan_id = m.plan_id
ORDER BY p.monthly_fee DESC, m.name;

-- Q2: Members per plan and monthly revenue per plan.
-- Expected: Basic 2 members / 1600.00, Standard 2 / 2400.00,
-- Premium 2 / 4000.00.
SELECT p.plan_name,
       COUNT(m.member_id) AS member_count,
       SUM(p.monthly_fee) AS monthly_revenue
FROM plans p
JOIN members m ON m.plan_id = p.plan_id
GROUP BY p.plan_name
ORDER BY monthly_revenue DESC;

-- Q3: Total monthly revenue of the club.
-- Expected: 8000.00 (2*800 + 2*1200 + 2*2000).
SELECT SUM(p.monthly_fee) AS total_monthly_revenue
FROM members m
JOIN plans p ON p.plan_id = m.plan_id;

-- Q4: Visits per member, most active first. LEFT JOIN keeps members
-- with zero visits (Sneha) in the result with a count of 0.
-- Expected: Aarav 4, Ishita 3, Priya 3, Karan 2, Rahul 1, Sneha 0.
SELECT m.name, COUNT(c.checkin_id) AS total_visits
FROM members m
LEFT JOIN checkins c ON c.member_id = m.member_id
GROUP BY m.name
ORDER BY total_visits DESC, m.name;

-- Q5: Members who never checked in (anti-join).
-- Expected: Sneha only.
SELECT m.name
FROM members m
LEFT JOIN checkins c ON c.member_id = m.member_id
WHERE c.checkin_id IS NULL;

-- Q6: Active members — at least 3 visits (GROUP BY + HAVING).
-- Expected: Aarav (4), Ishita (3), Priya (3).
SELECT m.name, COUNT(c.checkin_id) AS total_visits
FROM members m
JOIN checkins c ON c.member_id = m.member_id
GROUP BY m.name
HAVING COUNT(c.checkin_id) >= 3
ORDER BY total_visits DESC, m.name;

-- Q7: Premium members paying above the club's average fee (subquery).
-- Average fee = 8000/6 = 1333.33, so only Premium (2000) qualifies.
-- Expected: Aarav, Priya.
SELECT m.name, p.plan_name, p.monthly_fee
FROM members m
JOIN plans p ON p.plan_id = m.plan_id
WHERE p.monthly_fee > (
    SELECT AVG(p2.monthly_fee)
    FROM members m2
    JOIN plans p2 ON p2.plan_id = m2.plan_id
)
ORDER BY m.name;
