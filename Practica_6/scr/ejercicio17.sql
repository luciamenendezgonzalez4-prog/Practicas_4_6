SELECT categoria, COUNT(*) AS accidentes
FROM (
    SELECT CASE
        WHEN aboard IS NULL OR aboard = 0 THEN 'Sin datos'
        WHEN fatalities = aboard THEN 'Sin supervivientes'
        ELSE 'Con supervivientes'
    END AS categoria
    FROM crash
) AS clasificacion
GROUP BY categoria
ORDER BY accidentes DESC;