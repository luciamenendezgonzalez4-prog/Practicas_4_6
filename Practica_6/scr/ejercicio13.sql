SELECT language,
       COUNT(*) AS paises
FROM countrylanguage
WHERE isofficial = 'T'
GROUP BY language
HAVING COUNT(*) >= 5
ORDER BY paises DESC, language ASC;