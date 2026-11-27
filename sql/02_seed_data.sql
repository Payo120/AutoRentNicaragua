-- ============================================================================
-- Caso de Estudio: Sistema de Gestión de Alquiler de Vehículos
-- Empresa: AutoRent Nicaragua
-- Archivo: 02_seed_data.sql
-- Descripción: Datos realistas de prueba (incluye todos los casos de ejemplo)
-- ============================================================================

-- 1. Insertar clientes
INSERT INTO clientes (nombres, apellidos, identificacion, telefono, correo, numero_licencia, fecha_registro)
VALUES
    ('Ana',     'López',   '001-140592-0012A', '8845-1021', 'ana.lopez@correo.ni',       'LIC-NI-100451', '2026-08-10'),
    ('Carlos',  'Ruiz',    '001-230888-0045B', '8721-3340', 'carlos.ruiz@correo.ni',     'LIC-NI-100892', '2026-08-15'),
    ('María',   'Pérez',   '001-091195-0078C', '8612-9084', 'maria.perez@correo.ni',     'LIC-NI-101204', '2026-09-01'),
    ('José',    'García',  '001-170385-0091D', '8934-5512', 'jose.garcia@correo.ni',     'LIC-NI-101567', '2026-09-12'),
    ('Laura',   'Díaz',    '001-050794-0023E', '8450-7761', 'laura.diaz@correo.ni',      'LIC-NI-102018', '2026-09-20'),
    ('Pedro',   'Gómez',   '001-291089-0064F', '8810-4429', 'pedro.gomez@correo.ni',     'LIC-NI-102490', '2026-09-25'),
    ('Sofía',   'Reyes',   '001-110296-0039G', '8576-2190', NULL,                        'LIC-NI-102833', '2026-10-05'),
    ('Roberto', 'Mendoza', '001-030683-0082H', '8790-6635', 'roberto.mendoza@correo.ni', 'LIC-NI-103115', '2026-10-18');

-- 2. Insertar vehículos
INSERT INTO vehiculos (placa, marca, modelo, anio, categoria, color, tarifa_diaria, estado)
VALUES
    ('M 284561', 'Toyota',  'Corolla', 2023, 'SEDAN',    'Blanco Perla', 35.00, 'DISPONIBLE'),
    ('M 319420', 'Hyundai', 'Tucson',  2024, 'SUV',      'Gris Grafito', 60.00, 'ALQUILADO'),
    ('M 198345', 'Kia',     'Picanto', 2022, 'SEDAN',    'Azul Marino',  25.00, 'DISPONIBLE'),
    ('M 405812', 'Toyota',  'Hilux',   2024, 'PICKUP',   'Plata',        80.00, 'ALQUILADO'),
    ('M 512904', 'Toyota',  'Hiace',   2023, 'MICROBUS', 'Blanco',       95.00, 'MANTENIMIENTO');

-- 3. Insertar contratos de alquiler
-- Nota: El vehículo 1 (Toyota Corolla) tiene exactamente 4 contratos (21 días, $735.00)
INSERT INTO alquileres (id_cliente, id_vehiculo, fecha_inicio, fecha_fin, tarifa_diaria_acordada, deposito_garantia, estado, observaciones)
VALUES
    (6, 1, '2026-10-01', '2026-10-08', 35.00, 100.00, 'FINALIZADO', 'Entrega y devolución sin novedades'),
    (7, 1, '2026-10-15', '2026-10-20', 35.00, 100.00, 'FINALIZADO', 'Cliente corporativo, tanque lleno'),
    (1, 1, '2026-11-01', '2026-11-06', 35.00, 100.00, 'FINALIZADO', 'Viaje a Granada y Rivas'),
    (2, 2, '2026-11-03', '2026-11-10', 60.00, 150.00, 'FINALIZADO', 'Incluye seguro cobertura amplia'),
    (3, 3, '2026-11-05', '2026-11-08', 25.00,  75.00, 'FINALIZADO', NULL),
    (4, 4, '2026-11-10', '2026-11-20', 80.00, 250.00, 'FINALIZADO', 'Uso empresarial zona norte'),
    (8, 5, '2026-11-14', '2026-11-19', 95.00, 300.00, 'ACTIVO',     'Traslado grupal turístico'),
    (5, 1, '2026-11-20', '2026-11-24', 35.00, 100.00, 'ACTIVO',     'Devolución programada en sucursal Managua'),
    (2, 3, '2026-11-22', '2026-11-25', 25.00,   0.00, 'CANCELADO',  'Cancelado por cambio de itinerario');
