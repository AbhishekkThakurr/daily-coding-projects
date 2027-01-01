-- Day 50 - Cricket Matches Analysis (SQL)
-- Self-contained practice script: schema, sample data, then analysis queries.
-- Expected results are noted in comments under each query.

CREATE TABLE teams (
    team_id   INTEGER PRIMARY KEY,
    team_name VARCHAR(50) NOT NULL,
    city      VARCHAR(50) NOT NULL
);

CREATE TABLE matches (
    match_id     INTEGER PRIMARY KEY,
    home_team_id INTEGER NOT NULL REFERENCES teams (team_id),
    away_team_id INTEGER NOT NULL REFERENCES teams (team_id),
    venue        VARCHAR(60) NOT NULL,
    winner_id    INTEGER REFERENCES teams (team_id)  -- NULL means a draw / no result
);

CREATE TABLE performances (
    performance_id INTEGER PRIMARY KEY,
    match_id       INTEGER NOT NULL REFERENCES matches (match_id),
    player_name    VARCHAR(60) NOT NULL,
    team_id        INTEGER NOT NULL REFERENCES teams (team_id),
    runs           INTEGER NOT NULL,
    wickets        INTEGER NOT NULL
);

INSERT INTO teams (team_id, team_name, city) VALUES
    (1, 'Panthers', 'Panipat'),
    (2, 'Titans',   'Delhi'),
    (3, 'Royals',   'Jaipur'),
    (4, 'Strikers', 'Mumbai');

INSERT INTO matches (match_id, home_team_id, away_team_id, venue, winner_id) VALUES
    (1, 1, 2, 'Panipat Oval', 1),
    (2, 3, 1, 'Jaipur Arena', 1),
    (3, 2, 4, 'Delhi Dome',   4),
    (4, 4, 3, 'Mumbai Bowl',  NULL),
    (5, 1, 4, 'Panipat Oval', 4),
    (6, 2, 3, 'Delhi Dome',   2);

INSERT INTO performances (performance_id, match_id, player_name, team_id, runs, wickets) VALUES
    (1, 1, 'Aarav', 1, 82, 1),
    (2, 1, 'Kabir', 2, 45, 2),
    (3, 2, 'Aarav', 1, 64, 0),
    (4, 2, 'Rohan', 3, 51, 1),
    (5, 3, 'Vihaan', 4, 97, 0),
    (6, 3, 'Kabir', 2, 30, 3),
    (7, 5, 'Vihaan', 4, 58, 2),
    (8, 5, 'Aarav', 1, 12, 1),
    (9, 6, 'Kabir', 2, 71, 1),
    (10, 6, 'Rohan', 3, 22, 2);

-- Q1: Wins per team (LEFT JOIN so winless teams still appear).
SELECT t.team_name, COUNT(m.match_id) AS wins
FROM teams t
LEFT JOIN matches m ON m.winner_id = t.team_id
GROUP BY t.team_id, t.team_name
ORDER BY wins DESC, t.team_name;
-- Expected: Panthers 2, Strikers 2, Titans 1, Royals 0

-- Q2: Top run scorers across all matches (only 100+ total runs).
SELECT p.player_name, t.team_name, SUM(p.runs) AS total_runs,
       COUNT(*) AS innings
FROM performances p
JOIN teams t ON t.team_id = p.team_id
GROUP BY p.player_name, t.team_name
HAVING SUM(p.runs) >= 100
ORDER BY total_runs DESC;
-- Expected: Aarav (Panthers) 158, Vihaan (Strikers) 155, Kabir (Titans) 146

-- Q3: Matches with no winner (draws / no result), with both team names.
SELECT m.match_id, h.team_name AS home_team, a.team_name AS away_team, m.venue
FROM matches m
JOIN teams h ON h.team_id = m.home_team_id
JOIN teams a ON a.team_id = m.away_team_id
WHERE m.winner_id IS NULL;
-- Expected: match 4, Strikers vs Royals at Mumbai Bowl

-- Q4: Best all-round single performance, labelled by a CASE expression.
SELECT p.player_name, p.runs, p.wickets,
       CASE
           WHEN p.runs >= 50 AND p.wickets >= 2 THEN 'Star all-rounder'
           WHEN p.runs >= 50 THEN 'Batting hero'
           WHEN p.wickets >= 2 THEN 'Bowling hero'
           ELSE 'Steady'
       END AS label
FROM performances p
ORDER BY p.runs + p.wickets * 20 DESC
LIMIT 3;
-- Expected (score = runs + wickets * 20): Aarav 82/1 = 102 'Batting hero',
-- Vihaan 58/2 = 98 'Star all-rounder', Vihaan 97/0 = 97 'Batting hero'.

-- Q5: Teams that have never won a match (anti-join).
SELECT t.team_name, t.city
FROM teams t
LEFT JOIN matches m ON m.winner_id = t.team_id
WHERE m.match_id IS NULL;
-- Expected: Royals, Jaipur
