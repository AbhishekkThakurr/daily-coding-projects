# Day 50 — Cricket Matches Analysis (SQL)

A self-contained SQL practice script: three tables (`teams`, `matches`,
`performances`), sample data, and five analysis queries with the expected
result written in comments under each query.

## Concepts

- `LEFT JOIN` so winless teams still appear in the wins table
- `GROUP BY` + `HAVING` to keep only 100+ run scorers
- Joining the same table twice (home team and away team) with aliases
- `CASE` expression to label all-round performances
- Anti-join (`LEFT JOIN ... WHERE ... IS NULL`) for teams that never won

## How to run

Open `cricket_matches.sql` in any SQL engine (MySQL, PostgreSQL, SQLite)
and run it top to bottom — schema and data first, then the queries.

## Sample result

Q1 — wins per team:

```text
Panthers  2
Strikers  2
Titans    1
Royals    0
```

Q2 — top run scorers (100+ runs):

```text
Aarav   Panthers  158
Vihaan  Strikers  155
Kabir   Titans    146
```
