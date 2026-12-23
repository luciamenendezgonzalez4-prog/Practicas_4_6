SELECT city.name AS ciudad,
       country.name AS pais,
       city.population
FROM city
INNER JOIN country
ON city.countrycode = country.code
WHERE city.population > 8000000
ORDER BY city.population DESC;