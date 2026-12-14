# University Course Enrollments Analysis (SQL)

A self-contained practice script over three tables — `students`, `courses`, and `enrollments` (the junction table linking them, with a grade that stays `NULL` while a course is in progress).

## What it does

Creates the schema, inserts sample data (5 students, 5 courses, 11 enrollments), then answers seven questions:

1. Every enrollment with student and course names (3-table `JOIN`).
2. Students enrolled per course (`LEFT JOIN` + `GROUP BY` + `COUNT`).
3. Total credits each student has signed up for (`SUM` over a join).
4. Courses with at least 3 enrollments (`GROUP BY` + `HAVING`).
5. Students who earned an `A` in Programming in Java (`JOIN` + `WHERE`).
6. Enrollments still in progress (`grade IS NULL`).
7. Branch-wise count of distinct enrolled students (`COUNT(DISTINCT ...)`).

Each query carries its expected result in a comment, verified by running the script.

## Concepts

- `CREATE TABLE` with primary keys, foreign keys, and a composite primary key
- Junction (many-to-many) table design
- Inner `JOIN` across three tables and `LEFT JOIN` for zero-count rows
- `GROUP BY` with `COUNT`, `SUM`, and `HAVING`
- `NULL` handling with `IS NULL`
- `COUNT(DISTINCT ...)` to avoid double-counting

## How to run

Paste `analysis.sql` into any SQL database (SQLite, MySQL, PostgreSQL), or from the terminal:

```bash
sqlite3 :memory: < analysis.sql
```

## Sample run (selected queries)

```text
-- Q2: students per course
Database Management Systems|3
Programming in Java|3
Cyber Security|2
Discrete Structures|2
Thermodynamics|1

-- Q3: total credits per student
Aarav Sharma|11
Ishita Verma|11
Priya Nair|7
Rahul Singh|7
Karan Mehta|4

-- Q6: still in progress
Ishita Verma|Cyber Security
```
