SELECT UPPER(title) || ' (' || SUBSTR(release_date, 1, 4) || ')' AS ficha,
       vote_average
FROM movies
WHERE title LIKE 'The Lord of the Rings%'
OR title LIKE 'The Hobbit%'
ORDER BY release_date ASC;