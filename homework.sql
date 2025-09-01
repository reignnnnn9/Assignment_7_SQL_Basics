-- 1. How many users have 'travel' in their bio?
-- Type: Counting, filtering by string pattern.
SELECT COUNT(*) as travel_user_count FROM users
WHERE bio LIKE '%travel%';
--Returns 2

-- 2. How many posts were created between May 1st and May 10th, 2023?
-- Type: Counting, filtering by date range.
SELECT COUNT(*) as post_count FROM posts
WHERE created_at BETWEEN '2023-05-01' AND '2023-05-10';
--Returns 1

-- 3. What user has the most comments? (return the user_id)
-- Type: Aggregation, grouping, ordering, limiting.
SELECT user_id, COUNT(*) as comment_count
FROM comments
GROUP BY user_id 
ORDER BY comment_count DESC
LIMIT 4;
--Returns user_id 2,3,7 and 11 gave limit 4 since 4 users are tied

-- 4. How many users have usernames that end with 'er'?
-- Type: Counting, filtering by string pattern.
SELECT COUNT(*) as er_count FROM users
WHERE username LIKE '%er';
--Returns 2

-- 5. What post has the most comments? (return the post_id)
-- Type: Aggregation, grouping, ordering, limiting.
SELECT post_id, COUNT(*) as comment_count
FROM comments
GROUP BY post_id
ORDER BY comment_count DESC;
--All have same comment count

-- 6. How many different user IDs have posted content?
-- Type: Counting distinct values.
SELECT COUNT(user_id) FROM posts;
--Returns 50

-- 7. What user has the most people following them? (return the user_id)
-- Type: Aggregation, grouping, ordering, limiting.
SELECT follower_id, COUNT(*) AS follower_count
FROM following
GROUP BY follower_id
ORDER BY follower_count DESC;
--All have same about of followers

-- 8. From users who joined in February 2023, how many have usernames containing 'john'?
-- Type: Counting, filtering by date and string pattern.
SELECT username, COUNT(*) as usernames_w_john 
FROM users
WHERE created_at LIKE '2023-02-%' AND username LIKE '%john%';
--Returns null 0

-- 9. From users who joined in March 2023, how many have usernames containing 'mar'?
-- Type: Counting, filtering by date and string pattern.
SELECT username, COUNT(*) as usernames_w_mar
FROM users
WHERE created_at LIKE '2023-03-%' AND username LIKE '%mar%'
--Returns null 0

-- 10. What post has the most reactions? (return the post_id)
-- Type: Aggregation, grouping, ordering, limiting.
SELECT post_id, COUNT(*) AS reaction_count
FROM reactions
GROUP BY post_id
ORDER BY reaction_count DESC;
--All have same number of reactions
