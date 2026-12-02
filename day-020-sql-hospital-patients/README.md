# Hospital Patients & Appointments Analysis (SQL)

A self-contained SQL practice script built around a small hospital: three
tables (`patients`, `doctors`, `appointments`) and six queries that answer
real hospital questions.

## What it does

- Creates the three tables with primary keys and foreign keys, and fills
  them with small, readable sample data (5 patients, 4 doctors,
  7 appointments).
- Answers six questions:
  1. Total fee collected from all appointments.
  2. Total fee paid by each patient, biggest payer first.
  3. Doctors who have no appointments yet.
  4. Patients who visited more than once.
  5. Every appointment with patient and doctor names, labelled
     `HIGH FEE` or `STANDARD FEE`.
  6. How many appointments each specialization handled.
- The expected result of every query is written in comments under it, so
  you can check your own output while practising.

## Concepts used

- `CREATE TABLE` with `PRIMARY KEY` and `FOREIGN KEY`
- `JOIN` across three tables to combine patients, appointments and doctors
- `LEFT JOIN` + `IS NULL` to find doctors with no appointments
- `GROUP BY` with `SUM` / `COUNT`, and `HAVING` to filter groups
- `CASE ... WHEN ... THEN ... ELSE ... END` for labelling rows
- `ORDER BY` with a secondary sort key for stable output

## How to run

In MySQL:

```bash
mysql -u root -p < hospital-patients.sql
```

Or in SQLite (the file uses only standard SQL):

```bash
sqlite3 :memory: < hospital-patients.sql
```

## Sample run

```text
$ sqlite3 :memory: < hospital-patients.sql
8500
Ishita|3000
Aarav|1600
Rahul|1500
Priya|1200
Sana|1200
4|Dr. Singh|Neurology
Aarav|2
Ishita|2
1|Aarav|Dr. Verma|2026-11-10|800|STANDARD FEE
2|Ishita|Dr. Sharma|2026-11-11|1500|HIGH FEE
3|Priya|Dr. Gupta|2026-11-12|1200|STANDARD FEE
4|Aarav|Dr. Verma|2026-11-15|800|STANDARD FEE
5|Rahul|Dr. Sharma|2026-11-16|1500|HIGH FEE
6|Ishita|Dr. Sharma|2026-11-18|1500|HIGH FEE
7|Sana|Dr. Gupta|2026-11-20|1200|STANDARD FEE
Cardiology|3
Dermatology|2
Orthopedics|2
```

(One block per query, in order Q1 to Q6.)
