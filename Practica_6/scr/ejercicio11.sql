WITH clasificacion AS (
    SELECT CASE
        WHEN runtime < 90 THEN 'Corta'
        WHEN runtime BETWEEN 90 AND 120 THEN 'Normal'
        ELSE 'Larga'
    END AS categoria
    FROM movies
    WHERE runtime IS NOT NULL
)
SELECT categoria, COUNT(*) AS peliculas
FROM clasificacion
GROUP BY categoria
ORDER BY peliculas DESC;