# Fitness Club Memberships Analysis — SQL

A self-contained SQL practice script for a fitness club: membership plans, members, and gym check-ins, followed by seven analysis queries with expected results in comments.

## Concepts

- Schema design with primary keys and foreign keys (`plans`, `members`, `checkins`)
- `JOIN` to combine members with their plan details
- `GROUP BY` with `COUNT` / `SUM` for members and revenue per plan
- `LEFT JOIN` + `COUNT` to keep zero-visit members in the result
- Anti-join (`LEFT JOIN ... WHERE ... IS NULL`) to find members who never checked in
- `GROUP BY ... HAVING` to filter active members (3+ visits)
- Scalar subquery with `AVG` to find members paying above the average fee

## How to run

Run `fitness_club_memberships.sql` in MySQL or SQLite — it creates the tables, inserts sample data, and runs all seven queries.

## Sample results (verified)

```text
Q2  Premium  2 members  4000
    Standard 2 members  2400
    Basic    2 members  1600
Q3  Total monthly revenue: 8000
Q4  Aarav 4, Ishita 3, Priya 3, Karan 2, Rahul 1, Sneha 0 visits
Q5  Never checked in: Sneha
Q6  Active (3+ visits): Aarav, Ishita, Priya
Q7  Above-average fee: Aarav, Priya (Premium)
```
