SELECT original_language,
       AVG(vote_average) AS media
FROM movies
WHERE runtime IS NOT NULL
AND runtime > 0
GROUP BY original_language
HAVING AVG(vote_average) > 6
AND COUNT(*) >= 20
ORDER BY media DESC;