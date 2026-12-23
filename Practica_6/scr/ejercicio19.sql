SELECT original_language,
       COUNT(*) AS peliculas,
       ROUND(AVG(vote_average), 2) AS nota
FROM movies
GROUP BY original_language
HAVING COUNT(*) >= 20
AND AVG(vote_average) > (
    SELECT AVG(vote_average)
    FROM movies
)
ORDER BY nota DESC;