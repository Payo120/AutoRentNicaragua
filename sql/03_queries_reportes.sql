-- ============================================================================
-- Caso de Estudio: Sistema de Gestión de Alquiler de Vehículos
-- Archivo: 03_queries_reportes.sql
-- Descripción: Consultas SQL utilizadas en los reportes de JasperReports
-- ============================================================================

-- ----------------------------------------------------------------------------
-- Consulta del Reporte 1: Reporte general de alquileres de vehículos
-- ----------------------------------------------------------------------------
SELECT
    a.id_alquiler,
    LPAD(a.id_alquiler::TEXT, 3, '0') AS codigo_contrato,
    c.nombres || ' ' || c.apellidos AS cliente,
    v.marca || ' ' || v.modelo AS vehiculo,
    v.placa,
    a.fecha_inicio,
    a.fecha_fin,
    TO_CHAR(a.fecha_inicio, 'DD/MM/YYYY') || ' - ' || TO_CHAR(a.fecha_fin, 'DD/MM/YYYY') AS periodo,
    (a.fecha_fin - a.fecha_inicio) AS dias,
    a.tarifa_diaria_acordada AS tarifa_diaria,
    ((a.fecha_fin - a.fecha_inicio) * a.tarifa_diaria_acordada)::NUMERIC(12,2) AS importe,
    a.deposito_garantia,
    a.estado
FROM alquileres a
INNER JOIN clientes c  ON c.id_cliente  = a.id_cliente
INNER JOIN vehiculos v ON v.id_vehiculo = a.id_vehiculo
ORDER BY a.id_alquiler ASC;

-- ----------------------------------------------------------------------------
-- Consulta del Reporte 2: Historial de alquileres por vehículo
-- (En JasperReports se reemplaza el valor 1 por el parámetro $P{P_ID_VEHICULO})
-- ----------------------------------------------------------------------------
SELECT
    v.id_vehiculo,
    v.placa,
    v.marca,
    v.modelo,
    v.marca || ' ' || v.modelo AS nombre_vehiculo,
    v.anio,
    v.categoria,
    v.color,
    v.estado AS estado_vehiculo,
    a.id_alquiler,
    LPAD(a.id_alquiler::TEXT, 3, '0') AS codigo_contrato,
    c.nombres || ' ' || c.apellidos AS cliente,
    c.telefono,
    a.fecha_inicio,
    a.fecha_fin,
    (a.fecha_fin - a.fecha_inicio) AS dias,
    a.tarifa_diaria_acordada AS tarifa_diaria,
    ((a.fecha_fin - a.fecha_inicio) * a.tarifa_diaria_acordada)::NUMERIC(12,2) AS importe,
    a.estado AS estado_contrato
FROM vehiculos v
LEFT JOIN alquileres a ON a.id_vehiculo = v.id_vehiculo
LEFT JOIN clientes c   ON c.id_cliente  = a.id_cliente
WHERE v.id_vehiculo = 1
ORDER BY a.fecha_inicio ASC, a.id_alquiler ASC;
