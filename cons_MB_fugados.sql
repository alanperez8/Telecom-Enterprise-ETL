SELECT
  cliente,
  nombre_plan,
  COUNT(id_log) AS eventos_conexion,
  SUM(megabytes_consumidos) AS mb_fugados
FROM vw_consumo_limpio
WHERE auditoria_estatus = 'Alerta: cliente cancelado'
GROUP BY cliente, nombre_plan
ORDER BY mb_fugados DESC;
