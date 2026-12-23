WITH clasificacion AS (
    SELECT title,
           vote_average,
           CASE
               WHEN vote_average < 5 THEN 'mala'
               WHEN vote_average < 7 THEN 'regular'
               ELSE 'buena'
           END AS calificacion
    FROM movies
)

SELECT calificacion,
       COUNT(*) AS cantidad_peliculas
FROM clasificacion
GROUP BY calificacion
ORDER BY cantidad_peliculas DESC;