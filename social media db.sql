
-- =====================================
-- POSTGRESQL PRACTICAL ASSESSMENT
-- SOCIAL MEDIA DATABASE
-- =====================================

-- TASK 1: CREATE DATABASE
CREATE DATABASE social_media_db;


-- TASK 2: CREATE TABLES
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE,
    email VARCHAR(100) UNIQUE,
    full_name VARCHAR(100),
    created_at TIMESTAMP
);

CREATE TABLE posts (
    post_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    content TEXT,
    created_at TIMESTAMP
);

CREATE TABLE comments (
    comment_id SERIAL PRIMARY KEY,
    post_id INTEGER REFERENCES posts(post_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP
);

CREATE TABLE likes (
    like_id SERIAL PRIMARY KEY,
    post_id INTEGER REFERENCES posts(post_id),
    user_id INTEGER REFERENCES users(user_id),
    created_at TIMESTAMP
);

SELECT table_name
FROM information_schema.tables
WHERE table_schema = 'public';


-- TASK 3: INSERT SAMPLE DATA
INSERT INTO users (username, email, full_name, created_at)
VALUES
('abel', 'abel@gmail.com', 'Abel Tesfaye', CURRENT_TIMESTAMP),
('aubrey', 'aubrey@gmail.com', 'Aubrey Graham', CURRENT_TIMESTAMP),
('oliver', 'oliver@gmail.com', 'Oliver Queen', CURRENT_TIMESTAMP),
('barry', 'barry@gmail.com', 'Barry Allen', CURRENT_TIMESTAMP),
('laurel', 'laurel@gmail.com', 'Laurel Lance', CURRENT_TIMESTAMP);

SELECT * FROM users;

INSERT INTO posts (user_id, content, created_at)
VALUES
(1, 'Welcome to my new social media account!',CURRENT_TIMESTAMP),
(2, 'Learning PostgreSQL is actually fun.',CURRENT_TIMESTAMP),
(3, 'Beautiful day to explore the world.', CURRENT_TIMESTAMP),
(4, 'Just finished my first coding project.', CURRENT_TIMESTAMP),
(5, 'Consistency is the key to success.', CURRENT_TIMESTAMP),
(1, 'Working on becoming a better developer.', CURRENT_TIMESTAMP),
(2, 'Technology keeps changing the world.', CURRENT_TIMESTAMP),
(3, 'Never stop learning new things.', CURRENT_TIMESTAMP);

SELECT * FROM posts;

INSERT INTO comments (post_id, user_id, comment_text, created_at)
VALUES
(1,2, 'Welcome to the platform!', CURRENT_TIMESTAMP),
(1,3, 'Great to have you here.', CURRENT_TIMESTAMP),
(2,1, 'I agree, SQL is interesting.', CURRENT_TIMESTAMP),
(3,4, 'That sounds amazing!', CURRENT_TIMESTAMP),
(4,5, 'Congratulations on your project.', CURRENT_TIMESTAMP),
(5,1, 'Absolutely true!', CURRENT_TIMESTAMP),
(6, 3, 'Keep pushing forward.', CURRENT_TIMESTAMP),
(7, 4, 'Technology is incredible.', CURRENT_TIMESTAMP),
(8, 2, 'Learning never ends.', CURRENT_TIMESTAMP),
(2, 5, 'Keep up the good work!', CURRENT_TIMESTAMP);

SELECT * FROM comments;

INSERT INTO likes (post_id, user_id, created_at)
VALUES
(1,2, CURRENT_TIMESTAMP),
(1,3, CURRENT_TIMESTAMP),
(2,1, CURRENT_TIMESTAMP),
(2,4, CURRENT_TIMESTAMP),
(3,2, CURRENT_TIMESTAMP),
(4,5, CURRENT_TIMESTAMP),
(5,1, CURRENT_TIMESTAMP),
(6,4, CURRENT_TIMESTAMP),
(7,3, CURRENT_TIMESTAMP),
(8,5, CURRENT_TIMESTAMP);

SELECT * FROM likes;

SELECT COUNT(*) FROM users;

SELECT COUNT(*) FROM posts;

SELECT COUNT(*) FROM comments;

SELECT COUNT(*) FROM likes;


-- TASK 4: RETRIEVE DATA

-- 1. Display all users
SELECT * FROM users;

-- 2. Display all posts
SELECT * FROM posts;

-- 3. Display all comments
SELECT * FROM comments;

-- 4. Display posts created by a particular user
SELECT *
FROM posts
WHERE user_id = 1;

-- 5. Display usernames starting with 'a'
SELECT *
FROM users
WHERE username LIKE 'a%';

-- 6. Display posts created after a specific date
SELECT *
FROM posts
WHERE created_at > '2026-01-01';

-- 7. Display posts in descending creation date
SELECT *
FROM posts
ORDER BY created_at DESC;

-- 8. Count registered users
SELECT COUNT(*) FROM users;

-- 9. Count posts
SELECT COUNT(*) FROM posts;

-- 10. Count comments
SELECT COUNT(*) FROM comments;



-- TASK 5: JOIN

-- 1. Display each post alongside its creator's username
SELECT
    posts.content,
    users.username
FROM posts
INNER JOIN users
ON posts.user_id = users.user_id;


-- 2. Display each comment alongside its author's username
SELECT
    comments.comment_text,
    users.username
FROM comments
INNER JOIN users
ON comments.user_id = users.user_id;


-- 3. Display each comment alongside its post
SELECT
    comments.comment_text,
    posts.content
FROM comments
INNER JOIN posts
ON comments.post_id = posts.post_id;


-- 4. Display all posts alongside their comments
SELECT
    posts.content,
    comments.comment_text
FROM posts
LEFT JOIN comments
ON posts.post_id = comments.post_id;


-- 5. Display each post alongside its number of likes
SELECT
    posts.post_id,
    posts.content,
    COUNT(likes.like_id) AS total_likes
FROM posts
LEFT JOIN likes
ON posts.post_id = likes.post_id
GROUP BY posts.post_id, posts.content;


-- 6. Display usernames alongside their posts
SELECT
    users.username,
    posts.content
FROM users
INNER JOIN posts
ON users.user_id = posts.user_id;



-- TASK 6: UPDATE AND DELETE

-- 1. Update a user's full name
UPDATE users
SET full_name = 'Alex Johnson'
WHERE user_id = 1;


-- 2. Change the content of an existing post
UPDATE posts
SET content = 'Welcome to my updated social media account!'
WHERE post_id = 1;


-- 3. Delete a comment using its comment ID
DELETE FROM comments
WHERE comment_id = 1;


-- 4. Delete a post using its post ID

-- First delete dependent comments
DELETE FROM comments
WHERE post_id = 8;

-- Then delete dependent likes
DELETE FROM likes
WHERE post_id = 8;

-- Finally delete the post
DELETE FROM posts
WHERE post_id = 8;



-- TASK 7: DATABASE MODIFICATION

-- 1. Add bio column
ALTER TABLE users
ADD COLUMN bio TEXT;


-- 2. Add profile_picture column
ALTER TABLE users
ADD COLUMN profile_picture VARCHAR(255);


-- 3. Increase username maximum length to 100
ALTER TABLE users
ALTER COLUMN username TYPE VARCHAR(100);


-- 4. Create an index on posts using user_id
CREATE INDEX idx_posts_user_id
ON posts(user_id);



-- TASK 8: FINAL CHALLENGE

-- TASK 8: FINAL CHALLENGE

-- 1. Display usernames and total number of posts
-- Include users who have not created posts

SELECT
    users.username,
    COUNT(posts.post_id) AS total_posts
FROM users
LEFT JOIN posts
ON users.user_id = posts.user_id
GROUP BY users.user_id, users.username;


-- 2. Display the five most liked posts

SELECT
    posts.content,
    users.username,
    COUNT(likes.like_id) AS total_likes
FROM posts
INNER JOIN users
ON posts.user_id = users.user_id
LEFT JOIN likes
ON posts.post_id = likes.post_id
GROUP BY posts.post_id, posts.content, users.username
ORDER BY total_likes DESC
LIMIT 5;


-- 3. Find users who have never created a post

SELECT
    users.user_id,
    users.username
FROM users
LEFT JOIN posts
ON users.user_id = posts.user_id
WHERE posts.post_id IS NULL;


-- 4. Display username, post content and comment text
-- For posts that have received comments

SELECT
    users.username,
    posts.content,
    comments.comment_text
FROM users
INNER JOIN posts
ON users.user_id = posts.user_id
INNER JOIN comments
ON posts.post_id = comments.post_id;

