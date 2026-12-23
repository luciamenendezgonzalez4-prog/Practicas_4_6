SELECT title, original_language, budget
FROM movies
WHERE original_language NOT IN ('en', 'fr', 'es')
AND budget > 50000000
ORDER BY budget DESC;