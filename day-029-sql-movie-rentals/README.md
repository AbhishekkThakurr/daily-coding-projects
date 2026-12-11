# Movie Rentals Analysis (SQL)

A self-contained practice script for a small movie-rental store: three
tables (`customers`, `movies`, `rentals`) with sample data and five analysis
queries — the kind of reporting questions asked in DBMS lab work.

## Concepts

- `CREATE TABLE` with `PRIMARY KEY` and `REFERENCES` (foreign keys)
- `INNER JOIN` vs `LEFT JOIN` — keep rows with no match, or drop them
- `GROUP BY` with `COUNT` and `SUM` — aggregate per movie, per genre, per customer
- `ORDER BY` + `LIMIT` — find the single top customer
- `WHERE ... IS NULL` on a `LEFT JOIN` — the anti-join pattern (customers who never rented)
- `NULL` as meaningful data — `returned_on` is `NULL` while a movie is still out

## How to run

```bash
sqlite3 :memory: < analysis.sql
```

Any SQLite or MySQL client works — the syntax used is standard SQL.

## Sample run

```text
$ sqlite3 :memory: < analysis.sql
Inception|3
3 Idiots|2
Interstellar|2
The Shawshank Redemption|2
Dangal|1
Sci-Fi|315.0|5
Drama|147.0|3
Comedy|78.0|2
Ishita Verma|3 Idiots|2026-11-06
Rahul Mehta|The Shawshank Redemption|2026-11-08
Kabir Singh|Interstellar|2026-11-09
Aarav Sharma|3 Idiots|2026-11-10
Aarav Sharma|3|147.0
```

The five queries answer, in order: rentals per movie, income per genre,
movies currently out, the top-spending customer (Aarav Sharma, ₹147), and
customers who never rented (none in this sample — every customer has rented
at least once, which is itself the correct answer for Q5). Each query in
`analysis.sql` carries its expected result in a comment.
