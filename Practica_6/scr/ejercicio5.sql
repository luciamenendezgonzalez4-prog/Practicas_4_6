SELECT operator, fatalities, location
FROM crash
WHERE operator LIKE 'Air%'
AND fatalities >= 100
ORDER BY fatalities DESC;