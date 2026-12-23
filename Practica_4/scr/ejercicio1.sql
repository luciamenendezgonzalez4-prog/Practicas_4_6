SELECT title,
       budget,
       revenue,
       release_date,
       vote_average
FROM movies
WHERE budget = (
    SELECT MAX(budget)
    FROM movies
);