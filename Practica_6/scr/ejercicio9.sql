SELECT countrycode,
       COUNT(*) AS ciudades,
       SUM(population) AS poblacion_total
FROM city
GROUP BY countrycode
HAVING COUNT(*) > 100
ORDER BY ciudades DESC;