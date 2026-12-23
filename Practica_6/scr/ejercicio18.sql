SELECT operator,
       COUNT(*) AS accidentes,
       ROUND(AVG(fatalities), 1) AS media_muertos
FROM crash
WHERE operator IS NOT NULL
GROUP BY operator
HAVING COUNT(*) >= 30
ORDER BY media_muertos DESC;