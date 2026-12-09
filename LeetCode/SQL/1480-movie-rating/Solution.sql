# Write your MySQL query statement below
(
    SELECT 
      U.name AS results
    FROM Users U
    JOIN MovieRating M ON M.user_id = U.user_id
    GROUP BY U.user_id, U.name
    ORDER BY COUNT(M.movie_id) DESC, U.name ASC
    LIMIT 1
)

UNION ALL

(
    SELECT
       M1.title AS results
    FROM Movies M1
    JOIN MovieRating M ON M.movie_id = M1.movie_id
    WHERE created_at >= '2020-02-01' AND created_at < '2020-03-01'
    GROUP BY M.movie_id,M1.title
    ORDER BY AVG(rating) DESC, M1.title 
    LIMIT 1
);