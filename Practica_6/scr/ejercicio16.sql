WITH ciudades AS (
    SELECT countrycode, COUNT(*) AS num_ciudades
    FROM city
    GROUP BY countrycode
),
idiomas AS (
    SELECT countrycode, COUNT(*) AS num_idiomas
    FROM countrylanguage
    GROUP BY countrycode
)
SELECT country.name,
       ciudades.num_ciudades,
       idiomas.num_idiomas
FROM country
INNER JOIN ciudades
ON country.code = ciudades.countrycode
INNER JOIN idiomas
ON country.code = idiomas.countrycode
WHERE country.continent = 'South America'
ORDER BY ciudades.num_ciudades DESC;