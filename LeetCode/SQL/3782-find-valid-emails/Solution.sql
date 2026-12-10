SELECT user_id, email
FROM Users
WHERE email REGEXP '^[A-Za-z0-9_-]+@(test|domain|example|doe|leetcode)[.]com$'
ORDER BY user_id;