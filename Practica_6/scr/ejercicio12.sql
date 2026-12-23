SELECT COUNT(*) AS total,
       COUNT(flight_number) AS con_vuelo,
       COUNT(*) - COUNT(flight_number) AS sin_vuelo
FROM crash;