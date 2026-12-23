SELECT title, runtime, vote_average
FROM movies
WHERE runtime BETWEEN 90 AND 100
AND vote_average > 8
ORDER BY runtime DESC, title ASC;