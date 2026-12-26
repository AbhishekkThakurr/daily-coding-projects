-- Pharmacy Inventory Analysis
-- Self-contained practice script: schema + sample data + analysis queries.
-- Works in MySQL and SQLite (standard SQL only).

CREATE TABLE suppliers (
    supplier_id   INTEGER PRIMARY KEY,
    supplier_name VARCHAR(60) NOT NULL,
    city          VARCHAR(40) NOT NULL
);

CREATE TABLE medicines (
    medicine_id   INTEGER PRIMARY KEY,
    medicine_name VARCHAR(60) NOT NULL,
    category      VARCHAR(40) NOT NULL,
    supplier_id   INTEGER NOT NULL REFERENCES suppliers(supplier_id),
    unit_price    DECIMAL(8, 2) NOT NULL,
    stock_qty     INTEGER NOT NULL,
    reorder_level INTEGER NOT NULL
);

CREATE TABLE sales (
    sale_id     INTEGER PRIMARY KEY,
    medicine_id INTEGER NOT NULL REFERENCES medicines(medicine_id),
    qty_sold    INTEGER NOT NULL,
    sale_date   DATE NOT NULL
);

INSERT INTO suppliers VALUES
(1, 'MediSupply Ltd', 'Delhi'),
(2, 'HealthCare Distributors', 'Mumbai'),
(3, 'PharmaPlus', 'Bengaluru');

INSERT INTO medicines VALUES
(1, 'Paracetamol 500mg', 'Analgesic',   1,  25.00, 120, 50),
(2, 'Ibuprofen 400mg',   'Analgesic',   1,  45.00,  30, 40),
(3, 'Amoxicillin 250mg', 'Antibiotic',  2, 120.00,  80, 30),
(4, 'Cetirizine 10mg',   'Antihistamine', 2, 35.00,  15, 25),
(5, 'Omeprazole 20mg',   'Antacid',     3,  90.00,  60, 20),
(6, 'Vitamin D3',        'Supplement',  3, 250.00,  45, 15),
(7, 'Azithromycin 500mg','Antibiotic',  2, 180.00,  10, 20);

INSERT INTO sales VALUES
(1, 1, 40, '2026-12-01'),
(2, 1, 35, '2026-12-10'),
(3, 3, 20, '2026-12-05'),
(4, 5, 12, '2026-12-08'),
(5, 6,  8, '2026-12-12'),
(6, 3, 15, '2026-12-15');

-- Q1: Medicines that need reordering (stock at or below reorder level),
--     with their supplier.
-- Expected: Ibuprofen 400mg (30 <= 40), Cetirizine 10mg (15 <= 25),
--           Azithromycin 500mg (10 <= 20).
SELECT m.medicine_name, m.stock_qty, m.reorder_level, s.supplier_name
FROM medicines m
JOIN suppliers s ON s.supplier_id = m.supplier_id
WHERE m.stock_qty <= m.reorder_level
ORDER BY m.stock_qty;

-- Q2: Total inventory value per category.
-- Expected: Analgesic 4350.00, Antacid 5400.00, Antihistamine 525.00,
--           Antibiotic 11400.00, Supplement 11250.00.
SELECT category,
       COUNT(*) AS medicine_count,
       SUM(unit_price * stock_qty) AS inventory_value
FROM medicines
GROUP BY category
ORDER BY inventory_value DESC;

-- Q3: Revenue per medicine from sales (only medicines that sold).
-- Expected: Paracetamol 500mg 1875.00 (75 x 25),
--           Amoxicillin 250mg 4200.00 (35 x 120),
--           Omeprazole 20mg 1080.00 (12 x 90),
--           Vitamin D3 2000.00 (8 x 250).
SELECT m.medicine_name,
       SUM(s.qty_sold) AS total_qty_sold,
       SUM(s.qty_sold * m.unit_price) AS revenue
FROM medicines m
JOIN sales s ON s.medicine_id = m.medicine_id
GROUP BY m.medicine_id, m.medicine_name
ORDER BY revenue DESC;

-- Q4: Medicines that have never been sold (anti-join).
-- Expected: Ibuprofen 400mg, Cetirizine 10mg, Azithromycin 500mg.
SELECT m.medicine_name, m.category
FROM medicines m
LEFT JOIN sales s ON s.medicine_id = m.medicine_id
WHERE s.sale_id IS NULL
ORDER BY m.medicine_name;

-- Q5: Suppliers supplying more than one medicine, with average unit price.
-- Expected: MediSupply Ltd (2 medicines, avg 35.00),
--           HealthCare Distributors (3 medicines, avg 111.67),
--           PharmaPlus (2 medicines, avg 170.00).
SELECT s.supplier_name,
       COUNT(m.medicine_id) AS medicine_count,
       ROUND(AVG(m.unit_price), 2) AS avg_unit_price
FROM suppliers s
JOIN medicines m ON m.supplier_id = s.supplier_id
GROUP BY s.supplier_id, s.supplier_name
HAVING COUNT(m.medicine_id) > 1
ORDER BY medicine_count DESC, s.supplier_name;

-- Q6: Medicines priced above the overall average unit price.
-- Expected (average price = 103.57): Amoxicillin 250mg (120),
--           Vitamin D3 (250), Azithromycin 500mg (180).
SELECT medicine_name, unit_price
FROM medicines
WHERE unit_price > (SELECT AVG(unit_price) FROM medicines)
ORDER BY unit_price DESC;
