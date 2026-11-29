CREATE VIEW wv_resumen_facturacion AS
SELECT 
  f.id_factura,
  c.nombre AS cliente,
  c.estado,
  c.estatus AS estatus_cliente,
  p. nombre_plan,
  f. mes_facturado,
  f.monto_cobrado,
  CASE
    WHEN f.pagado = 1 THEN 'pagado'
    ELSE 'vencido / pendiente' 
   END AS estado_pago
FROM facturas_mensuales f 
INNER JOIN clientes c ON f.id_cliente = c. id_cliente
INNER JOIN planes p ON c.id_plan = p.id_plan;