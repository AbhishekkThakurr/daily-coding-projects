# Social Media Posts Analysis (SQL)

A self-contained practice script over four tables — `users`, `posts`,
`likes`, and `comments` — with sample data and six analysis queries.
The expected result of every query is written in comments in the script,
and the script was verified by running it in SQLite.

## Concepts

- Schema design with primary keys, foreign keys, and a composite primary
  key on `likes` (one like per user per post)
- `LEFT JOIN` to keep posts with zero likes or comments
- Anti-joins with `IS NULL` (posts with no likes, users who never posted)
- `GROUP BY` with `HAVING` to filter authors by total likes
- `COUNT(DISTINCT ...)` to combine likes and comments without double
  counting, plus a `CASE` engagement label

## How to run

Open `social-media-posts.sql` in any SQL client (SQLite, MySQL, or
PostgreSQL) and run it top to bottom — it creates the tables, inserts the
sample data, then runs the six queries.

## Sample result (Q1: likes per post)

```text
102 | Notes on graph algorithms    | meera | 4
101 | Morning run along the canal  | aarav | 3
104 | Sunrise over the fields      | kabir | 2
103 | Homemade pasta night         | aarav | 1
105 | Sketching the old city       | sana  | 0
```
