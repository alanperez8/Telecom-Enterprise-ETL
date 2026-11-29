import pandas as pd
import pyodbc

#creas la coneccion a sql server
conexion_str = (
    "DRIVER={ODBC Driver 17 for SQL Server};"
    "SERVER=localhost;"
    "DATABASE=TelecomEnterprise;"
    "Trusted_Connection=yes;"
)

# primero se definen las 3 consultas de negocio
query_alto_consumo = """
SELECT cliente, nombre_plan, SUM(megabytes_consumidos) AS total_mb
FROM vw_consumo_limpio
GROUP BY cliente, nombre_plan
ORDER BY total_mb DESC;
"""
query_ingresos_estado = """
SELECT estado, SUM(monto_cobrado) AS ingresos_totales
FROM vw_resumen_facturacion
WHERE estado_pago = 'Pagado'
GROUP BY estado
ORDER BY ingresos_totales DESC;
"""
query_fugas_servicio = """
SELECT cliente, nombre_plan, COUNT(id_log) AS eventos_conexion, SUM(megabytes_consumidos) AS mb_fugados
FROM vw_consumo_limpio
WHERE auditoria_estatus = 'Alerta: cliente cancelado'
GROUP BY cliente, nombre_plan
ORDER BY mb_fugados DESC;
"""

try:
    conexion = pyodbc.connect(conexion_str)
    print("Extrayendo datos de telecomEnterprise")

    #aqui se ejecutan las consultas y se guardan en dataframes de pandas
    df_consumo = pd.read_sql(query_alto_consumo, conexion)
    df_ingresos = pd.read_sql(query_ingresos_estado, conexion)
    df_fugas = pd.read_sql(query_fugas_servicio, conexion)

    #se exporta tod a un excel con 3 pestañas distintas
    archivo_salida = "reporte_Telecom_ejecutivos.xlsx"
    with pd.ExcelWriter(archivo_salida, engine="openpyxl") as writer:
        df_consumo.to_excel(writer,sheet_name="Alto_Consumo", index=False)
        df_ingresos.to_excel(writer,sheet_name="Ingresos_Por_Estado", index=False)
        df_fugas.to_excel(writer,sheet_name="Alertas_fugas", index=False)

    print(f"Reporte generado con exito: {archivo_salida}")
    conexion.close()

except Exception as e:
    print("Error en el proceso:",e)

