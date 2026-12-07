Proyecto Final - Farmacia Salud Total

Descripción del Negocio
Sistema de base de datos relacional diseñado para gestionar el inventario, clientes, proveedores y ventas de una farmacia.

 Orden de Ejecución de Scripts
Para ejecutar este proyecto correctamente sobre una base de datos vacía, siga este orden:
1. 01_ddl.sql: Crea la base de datos, tablas y restricciones.
2. 02_datos.sql: Inserta los datos de prueba (mínimo 10 por tabla).
3. 03_consultas.sql: Ejecuta las consultas de reportes (JOIN, GROUP BY, Subconsultas).
4. 04_objetos.sql: Crea la vista, el procedimiento y el trigger.
5. 05_seguridad.sql: Crea el usuario de solo lectura.
6. 06_indices.sql: Crea los índices para optimización.

Justificación del Índice
Se creó el índice IX_Medicamentos_Nombre porque las búsquedas por nombre de medicamento son muy frecuentes en el sistema de ventas, y esto acelera el tiempo de respuesta de las consultas.