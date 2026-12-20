-- Music Streaming Analysis — Day 38
-- A small self-contained practice script: schema + sample data + queries.
-- Tables: artists, songs, listeners, plays (one row per song play).
-- Works in MySQL and SQLite (plain standard SQL, no vendor functions).

CREATE TABLE artists (
    artist_id INT PRIMARY KEY,
    name      VARCHAR(50) NOT NULL,
    genre     VARCHAR(30) NOT NULL
);

CREATE TABLE songs (
    song_id    INT PRIMARY KEY,
    title      VARCHAR(60) NOT NULL,
    artist_id  INT NOT NULL,
    duration_s INT NOT NULL,
    FOREIGN KEY (artist_id) REFERENCES artists (artist_id)
);

CREATE TABLE listeners (
    listener_id INT PRIMARY KEY,
    name        VARCHAR(50) NOT NULL,
    plan        VARCHAR(20) NOT NULL
);

CREATE TABLE plays (
    play_id     INT PRIMARY KEY,
    listener_id INT NOT NULL,
    song_id     INT NOT NULL,
    played_on   DATE NOT NULL,
    FOREIGN KEY (listener_id) REFERENCES listeners (listener_id),
    FOREIGN KEY (song_id) REFERENCES songs (song_id)
);

INSERT INTO artists VALUES
    (1, 'Arijit Singh',   'Bollywood'),
    (2, 'Shreya Ghoshal', 'Bollywood'),
    (3, 'AP Dhillon',     'Punjabi Pop'),
    (4, 'Ed Sheeran',     'Pop');

INSERT INTO songs VALUES
    (1, 'Tum Hi Ho',      1, 262),
    (2, 'Kesariya',       1, 268),
    (3, 'Deewani Mastani', 2, 340),
    (4, 'Brown Munde',    3, 242),
    (5, 'Shape of You',   4, 234),
    (6, 'Perfect',        4, 263);

INSERT INTO listeners VALUES
    (1, 'Aarav',  'Premium'),
    (2, 'Ishita', 'Free'),
    (3, 'Rahul',  'Premium'),
    (4, 'Priya',  'Free'),
    (5, 'Karan',  'Premium');

-- Karan (listener 5) has not played anything yet.
INSERT INTO plays VALUES
    (1,  1, 1, '2026-12-10'),
    (2,  1, 2, '2026-12-10'),
    (3,  1, 1, '2026-12-11'),
    (4,  1, 5, '2026-12-12'),
    (5,  2, 4, '2026-12-10'),
    (6,  2, 4, '2026-12-11'),
    (7,  2, 1, '2026-12-12'),
    (8,  3, 5, '2026-12-11'),
    (9,  3, 6, '2026-12-12'),
    (10, 3, 5, '2026-12-13'),
    (11, 4, 3, '2026-12-12'),
    (12, 4, 1, '2026-12-13');

-- Q1: Every song with its artist and genre.
-- Expected: 6 rows, e.g. Tum Hi Ho / Arijit Singh / Bollywood,
-- Shape of You / Ed Sheeran / Pop.
SELECT s.title, a.name AS artist, a.genre
FROM songs s
JOIN artists a ON a.artist_id = s.artist_id
ORDER BY a.name, s.title;

-- Q2: Play count per song, most played first.
-- Expected: Tum Hi Ho 4, Shape of You 3, Brown Munde 2, Deewani Mastani 1,
-- Kesariya 1, Perfect 1.
SELECT s.title, COUNT(p.play_id) AS play_count
FROM songs s
LEFT JOIN plays p ON p.song_id = s.song_id
GROUP BY s.title
ORDER BY play_count DESC, s.title;

-- Q3: Total listening time per listener, in seconds.
-- Expected: Aarav 1026, Rahul 731, Ishita 746, Priya 602.
SELECT l.name, SUM(s.duration_s) AS total_seconds
FROM listeners l
JOIN plays p ON p.listener_id = l.listener_id
JOIN songs s ON s.song_id = p.song_id
GROUP BY l.name
ORDER BY total_seconds DESC;

-- Q4: Listeners who have never played a song (anti-join).
-- Expected: Karan only.
SELECT l.name
FROM listeners l
LEFT JOIN plays p ON p.listener_id = l.listener_id
WHERE p.play_id IS NULL;

-- Q5: Plays per genre.
-- Expected: Bollywood 6, Pop 4, Punjabi Pop 2.
SELECT a.genre, COUNT(p.play_id) AS play_count
FROM artists a
JOIN songs s ON s.artist_id = a.artist_id
JOIN plays p ON p.song_id = s.song_id
GROUP BY a.genre
ORDER BY play_count DESC;

-- Q6: Songs played more than the average plays per song.
-- 12 plays / 6 songs = 2 average, so only songs above 2.
-- Expected: Tum Hi Ho (4) and Shape of You (3).
SELECT s.title, COUNT(p.play_id) AS play_count
FROM songs s
JOIN plays p ON p.song_id = s.song_id
GROUP BY s.title
HAVING COUNT(p.play_id) > (SELECT COUNT(*) * 1.0 / COUNT(DISTINCT song_id)
                           FROM plays)
ORDER BY play_count DESC;
