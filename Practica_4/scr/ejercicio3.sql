WITH idiomas_promedio AS (
    SELECT original_language,
           AVG(vote_average) AS promedio_votos
    FROM movies
    GROUP BY original_language
)

SELECT m.title,
       m.original_language,
       m.vote_average,
       ROUND(i.promedio_votos, 2) AS promedio_idioma
FROM movies m
INNER JOIN idiomas_promedio i
    ON m.original_language = i.original_language
WHERE m.vote_average > i.promedio_votos
ORDER BY m.vote_average DESC;