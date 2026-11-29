SELECT
  estado,
  SUM(monto_cobrado) AS ingresos_totales
FROM vw_resumen_facturacion
WHERE estado_pago = 'Pagado'
GROUP BY estado
ORDER BY ingresos_totales DESC;
