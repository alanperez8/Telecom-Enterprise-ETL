SELECT
  cliente,
  nombre_plan,
  SUM(megabytes_consumidos) AS total_mb
FROM vw_consumo_limpio
GROUP BY cliente, nombre_plan
HAVING SUM(megabytes_consumidos) > 50000
ORDER BY total_mb DESC;