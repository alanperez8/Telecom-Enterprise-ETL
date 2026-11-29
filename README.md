# Telecom Enterprise: Auditoría de Consumo y Reportes Automáticos

Este proyecto conecta una base de datos en SQL Server con Python para limpiar registros de red, detectar fugas de datos en cuentas canceladas y generar automáticamente un reporte ejecutivo en Excel sin intervención manual.

---

## ¿Qué problema resuelve?
En una empresa de telecomunicaciones, si el sistema de cobranza y el registro de antenas no están sincronizados, pueden pasar dos cosas:
1. Clientes con servicio "cancelado" siguen consumiendo megabytes gratis.
2. Los datos llegan con valores vacíos (`NULL`), arruinando los reportes mensuales.

Este flujo limpia los datos desde la base de datos y entrega un Excel listo para tomar decisiones.

---

## Resultados clave encontrados
* **Fuga de red detectada (> 778 GB):** Al cruzar el tráfico de red con el estatus de los clientes, se detectaron más de **778 GB consumidos por cuentas canceladas** (principalmente de *Laura Ramírez* y *Ana Pérez*).
* **Ingresos por estado:** Se automatizó el cálculo de lo que se factura vs. lo que realmente se cobra en cada estado.

---

## 🛠️ Herramientas utilizadas
* **SQL Server (dbForge Studio):** Creación de tablas, limpieza de nulos (`COALESCE`), clasificación de consumo (`CASE WHEN`) y consultas de auditoría.
* **Python (PyCharm):** Extracción de datos con `pyodbc` y armado automático del Excel con `pandas`.

---

## 📁 ¿Qué contiene este repositorio?
* `00_TelecomEnterprise_esquema.sql` — Estructura de las 4 tablas principales (`planes`, `clientes`, `facturas_mensuales` y `log_consumo_red`).
* `vista_Consumo_limpio.sql` — Vista que limpia valores vacíos y clasifica el nivel de consumo.
* `vista_Resumen_facturacion.sql` — Vista con el estatus de pago y facturación por cliente.
* `cons_ingresos_por_estado.sql` — Consulta de ingresos totales por estado.
* `cons_mb_consumidos.sql` — Consulta de los clientes con mayor consumo de datos.
* `cons_MB_fugados.sql` — Consulta que detecta el tráfico de red en cuentas canceladas.
* `optimizador_reportes.py` — Script en Python que se conecta a SQL Server y arma el Excel automáticamente.
* `reporte_Telecom_ejecutivos.xlsx` — Reporte final generado con 3 pestañas (`Alto_Consumo`, `Ingresos_Por_Estado` y `Alerta_Fugas`).

---

## ▶️ Cómo probarlo
1. Ejecuta `00_TelecomEnterprise_esquema.sql` y las dos vistas en tu servidor de **SQL Server**.
2. Instala las librerías necesarias en Python:
   ```bash
   pip install pandas pyodbc openpyxl
   ```
3. Ajusta el nombre de tu servidor en `optimizador_reportes.py` y ejecútalo para generar el Excel.
