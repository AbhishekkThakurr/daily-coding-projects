-- University Course Enrollments Analysis
-- Practice script: students, courses and enrollments.
-- Run it in any SQL database (SQLite, MySQL, PostgreSQL) top to bottom.

CREATE TABLE students (
    student_id INT PRIMARY KEY,
    name       VARCHAR(50) NOT NULL,
    branch     VARCHAR(20) NOT NULL
);

CREATE TABLE courses (
    course_id   INT PRIMARY KEY,
    course_name VARCHAR(60) NOT NULL,
    credits     INT NOT NULL
);

CREATE TABLE enrollments (
    student_id INT NOT NULL,
    course_id  INT NOT NULL,
    grade      CHAR(2),              -- NULL while the course is in progress
    PRIMARY KEY (student_id, course_id),
    FOREIGN KEY (student_id) REFERENCES students (student_id),
    FOREIGN KEY (course_id)  REFERENCES courses (course_id)
);

INSERT INTO students VALUES
    (1, 'Aarav Sharma',  'CSE'),
    (2, 'Ishita Verma',  'CSE'),
    (3, 'Rahul Singh',   'ECE'),
    (4, 'Priya Nair',    'CSE'),
    (5, 'Karan Mehta',   'ME');

INSERT INTO courses VALUES
    (101, 'Programming in Java', 4),
    (102, 'Database Management Systems', 4),
    (103, 'Discrete Structures', 3),
    (104, 'Cyber Security', 3),
    (105, 'Thermodynamics', 4);

INSERT INTO enrollments VALUES
    (1, 101, 'A'),
    (1, 102, 'B'),
    (1, 103, 'A'),
    (2, 101, 'A'),
    (2, 102, 'A'),
    (2, 104, NULL),
    (3, 101, 'C'),
    (3, 104, 'B'),
    (4, 102, 'B'),
    (4, 103, 'C'),
    (5, 105, 'A');

-- Q1: Every enrollment with student and course names (3-table JOIN)
-- Expected: 11 rows, e.g. Aarav Sharma | Programming in Java | A
SELECT s.name AS student, c.course_name, e.grade
FROM enrollments e
JOIN students s ON s.student_id = e.student_id
JOIN courses  c ON c.course_id  = e.course_id
ORDER BY s.name, c.course_name;

-- Q2: How many students are enrolled in each course?
-- Expected: DBMS 3, Java 3, Cyber Security 2, Discrete Structures 2, Thermodynamics 1
SELECT c.course_name, COUNT(e.student_id) AS enrolled_students
FROM courses c
LEFT JOIN enrollments e ON e.course_id = c.course_id
GROUP BY c.course_name
ORDER BY enrolled_students DESC, c.course_name;

-- Q3: Total credits each student has signed up for
-- Expected: Aarav Sharma 11, Ishita Verma 11, Priya Nair 7, Rahul Singh 7, Karan Mehta 4
SELECT s.name AS student, SUM(c.credits) AS total_credits
FROM students s
JOIN enrollments e ON e.student_id = s.student_id
JOIN courses c     ON c.course_id  = e.course_id
GROUP BY s.name
ORDER BY total_credits DESC, s.name;

-- Q4: Courses with at least 3 enrollments (GROUP BY + HAVING)
-- Expected: Database Management Systems (3), Programming in Java (3)
SELECT c.course_name, COUNT(*) AS enrollments_count
FROM enrollments e
JOIN courses c ON c.course_id = e.course_id
GROUP BY c.course_name
HAVING COUNT(*) >= 3
ORDER BY c.course_name;

-- Q5: Students who earned an 'A' in Programming in Java (JOIN + WHERE)
-- Expected: Aarav Sharma, Ishita Verma
SELECT s.name AS student
FROM students s
JOIN enrollments e ON e.student_id = s.student_id
JOIN courses c     ON c.course_id  = e.course_id
WHERE c.course_name = 'Programming in Java' AND e.grade = 'A'
ORDER BY s.name;

-- Q6: Enrollments still in progress (grade is NULL)
-- Expected: Ishita Verma | Cyber Security
SELECT s.name AS student, c.course_name
FROM enrollments e
JOIN students s ON s.student_id = e.student_id
JOIN courses  c ON c.course_id  = e.course_id
WHERE e.grade IS NULL;

-- Q7: Branch-wise count of distinct students who are enrolled anywhere
-- Expected: CSE 3, ECE 1, ME 1
SELECT s.branch, COUNT(DISTINCT s.student_id) AS enrolled_students
FROM students s
JOIN enrollments e ON e.student_id = s.student_id
GROUP BY s.branch
ORDER BY enrolled_students DESC, s.branch;
