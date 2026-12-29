-- Social Media Posts Analysis
-- Self-contained practice script: schema, sample data, then analysis queries.
-- Expected results are noted in comments after each query.

CREATE TABLE users (
    user_id   INTEGER PRIMARY KEY,
    username  VARCHAR(50) NOT NULL,
    city      VARCHAR(50)
);

CREATE TABLE posts (
    post_id   INTEGER PRIMARY KEY,
    user_id   INTEGER NOT NULL REFERENCES users (user_id),
    title     VARCHAR(100) NOT NULL
);

CREATE TABLE likes (
    post_id   INTEGER NOT NULL REFERENCES posts (post_id),
    user_id   INTEGER NOT NULL REFERENCES users (user_id),
    PRIMARY KEY (post_id, user_id)
);

CREATE TABLE comments (
    comment_id INTEGER PRIMARY KEY,
    post_id    INTEGER NOT NULL REFERENCES posts (post_id),
    user_id    INTEGER NOT NULL REFERENCES users (user_id),
    body       VARCHAR(200) NOT NULL
);

INSERT INTO users VALUES
    (1, 'aarav', 'Panipat'),
    (2, 'meera', 'Delhi'),
    (3, 'kabir', 'Panipat'),
    (4, 'sana',  'Jaipur'),
    (5, 'rohan', 'Delhi');

INSERT INTO posts VALUES
    (101, 1, 'Morning run along the canal'),
    (102, 2, 'Notes on graph algorithms'),
    (103, 1, 'Homemade pasta night'),
    (104, 3, 'Sunrise over the fields'),
    (105, 4, 'Sketching the old city');

INSERT INTO likes VALUES
    (101, 2), (101, 3), (101, 4),
    (102, 1), (102, 3), (102, 4), (102, 5),
    (103, 2),
    (104, 1), (104, 2);

INSERT INTO comments VALUES
    (1, 101, 2, 'Great pace!'),
    (2, 101, 4, 'Which route is this?'),
    (3, 102, 1, 'The BFS example helped a lot.'),
    (4, 102, 5, 'Can you share the slides?'),
    (5, 102, 3, 'Clear explanation, thanks.'),
    (6, 104, 2, 'Beautiful colours.');

-- Q1: Likes per post, most liked first (LEFT JOIN keeps unliked posts).
SELECT p.post_id, p.title, u.username AS author, COUNT(l.user_id) AS like_count
FROM posts p
JOIN users u ON u.user_id = p.user_id
LEFT JOIN likes l ON l.post_id = p.post_id
GROUP BY p.post_id, p.title, u.username
ORDER BY like_count DESC, p.post_id;
-- Expected: 102 (4), 101 (3), 104 (2), 103 (1), 105 (0)

-- Q2: Posts that received no likes at all (anti-join).
SELECT p.post_id, p.title, u.username AS author
FROM posts p
JOIN users u ON u.user_id = p.user_id
LEFT JOIN likes l ON l.post_id = p.post_id
WHERE l.post_id IS NULL;
-- Expected: 105 'Sketching the old city' by sana

-- Q3: Authors whose posts earned more than 3 likes in total.
SELECT u.username, COUNT(l.user_id) AS total_likes
FROM users u
JOIN posts p ON p.user_id = u.user_id
JOIN likes l ON l.post_id = p.post_id
GROUP BY u.username
HAVING COUNT(l.user_id) > 3
ORDER BY total_likes DESC, u.username;
-- Expected: aarav (4), meera (4)

-- Q4: Most commented post.
SELECT p.post_id, p.title, COUNT(c.comment_id) AS comment_count
FROM posts p
LEFT JOIN comments c ON c.post_id = p.post_id
GROUP BY p.post_id, p.title
ORDER BY comment_count DESC, p.post_id
LIMIT 1;
-- Expected: 102 'Notes on graph algorithms' with 3 comments

-- Q5: Users who have never posted.
SELECT u.username, u.city
FROM users u
LEFT JOIN posts p ON p.user_id = u.user_id
WHERE p.post_id IS NULL;
-- Expected: rohan (Delhi)

-- Q6: Engagement label per post from likes + comments.
SELECT p.post_id, p.title,
       COUNT(DISTINCT l.user_id) + COUNT(DISTINCT c.comment_id) AS engagement,
       CASE
           WHEN COUNT(DISTINCT l.user_id) + COUNT(DISTINCT c.comment_id) >= 6 THEN 'Popular'
           WHEN COUNT(DISTINCT l.user_id) + COUNT(DISTINCT c.comment_id) >= 3 THEN 'Active'
           ELSE 'Quiet'
       END AS label
FROM posts p
LEFT JOIN likes l ON l.post_id = p.post_id
LEFT JOIN comments c ON c.post_id = p.post_id
GROUP BY p.post_id, p.title
ORDER BY engagement DESC, p.post_id;
-- Expected: 102 Popular (7), 101 Active (5), 104 Active (3),
--           103 Quiet (1), 105 Quiet (0)
