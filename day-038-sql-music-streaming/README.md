# Music Streaming Analysis (SQL)

A self-contained practice script over four tables — `artists`, `songs`, `listeners`, and `plays` (one row per song play) — with sample data and six analysis queries, each with its expected result in comments.

## Concepts

- `JOIN` across `songs` → `artists` and `plays` → `listeners` / `songs`
- `LEFT JOIN` + `COUNT` so songs with few plays still appear in rankings
- `SUM(duration_s)` for total listening time per listener
- Anti-join (`LEFT JOIN ... WHERE ... IS NULL`) to find listeners who never played anything
- `GROUP BY` genre with play counts
- `HAVING` with a scalar subquery: songs played more than the average plays per song

## How to run

Works in MySQL and SQLite (plain standard SQL, no vendor functions):

```bash
sqlite3 music.db < music_streaming.sql
# or, in MySQL:
mysql -u root -p < music_streaming.sql
```

## Sample results

Verified by running the script in SQLite:

```text
Q2 play count per song:  Tum Hi Ho 4, Shape of You 3, Brown Munde 2,
                         Deewani Mastani 1, Kesariya 1, Perfect 1
Q3 listening seconds:    Aarav 1026, Ishita 746, Rahul 731, Priya 602
Q4 never played:         Karan
Q5 plays per genre:      Bollywood 6, Pop 4, Punjabi Pop 2
Q6 above average (>2):   Tum Hi Ho (4), Shape of You (3)
```
