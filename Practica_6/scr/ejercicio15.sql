WITH medias AS (
    SELECT continent,
           ROUND(AVG(lifeexpectancy), 1) AS esperanza_media
    FROM country
    GROUP BY continent
)
SELECT country.name,
       country.continent,
       country.lifeexpectancy,
       medias.esperanza_media
FROM country
INNER JOIN medias
ON country.continent = medias.continent
WHERE country.continent = 'Africa'
AND country.lifeexpectancy > medias.esperanza_media
ORDER BY country.lifeexpectancy DESC;