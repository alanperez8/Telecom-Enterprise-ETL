CREATE VIEW vw_consumo_limpio AS
SELECT 
    l.id_log,
    c.nombre AS cliente,
    c.estado,
    c.estatus AS estatus_cliente,
    p.nombre_plan,
    p.tipo_servicio,
    l.fecha_hora,
    l.megabytes_consumidos,
    -- 1. Reemplaza los NULL en tipo_red por 'Sin registro'
    COALESCE(l.tipo_red, 'Sin registro') AS tipo_red_limpio,
    -- 2. Crea una bandera de auditoría si un cliente 'Cancelado' sigue consumiendo datos
    CASE 
        WHEN c.estatus = 'Cancelado' THEN 'Alerta: Cliente Cancelado'
        ELSE 'Normal'
    END AS auditoria_estatus
FROM log_consumo_red l
INNER JOIN clientes c ON l.id_cliente = c.id_cliente
INNER JOIN planes p ON c.id_plan = p.id_plan;
