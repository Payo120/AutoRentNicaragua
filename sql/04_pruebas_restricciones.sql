-- ============================================================================
-- Caso de Estudio: Sistema de Gestión de Alquiler de Vehículos
-- Archivo: 04_pruebas_restricciones.sql
-- Descripción: Pruebas automáticas de integridad (UNIQUE, CHECK, DEFAULT, FK)
-- ============================================================================

DO $$
DECLARE
    v_id_tmp BIGINT;
BEGIN
    RAISE NOTICE '=== INICIO DE PRUEBAS DE INTEGRIDAD (autorent_nicaragua) ===';

    -- 1. Probar UNIQUE en clientes.identificacion
    BEGIN
        INSERT INTO clientes (nombres, apellidos, identificacion, telefono, numero_licencia)
        VALUES ('Prueba', 'Duplicado', '001-140592-0012A', '8800-0001', 'LIC-TEST-001');
        RAISE EXCEPTION 'ERROR: Debió fallar identificacion duplicada';
    EXCEPTION WHEN unique_violation THEN
        RAISE NOTICE '[OK] UNIQUE clientes.identificacion bloqueó duplicado correctamente.';
    END;

    -- 2. Probar UNIQUE en vehiculos.placa
    BEGIN
        INSERT INTO vehiculos (placa, marca, modelo, anio, categoria, color, tarifa_diaria)
        VALUES ('M 284561', 'Nissan', 'Sentra', 2024, 'SEDAN', 'Negro', 40.00);
        RAISE EXCEPTION 'ERROR: Debió fallar placa duplicada';
    EXCEPTION WHEN unique_violation THEN
        RAISE NOTICE '[OK] UNIQUE vehiculos.placa bloqueó placa duplicada correctamente.';
    END;

    -- 3. Probar CHECK categoria inválida en vehiculos
    BEGIN
        INSERT INTO vehiculos (placa, marca, modelo, anio, categoria, color, tarifa_diaria)
        VALUES ('M 999001', 'Honda', 'CBR', 2024, 'MOTOCICLETA', 'Rojo', 20.00);
        RAISE EXCEPTION 'ERROR: Debió fallar categoria inválida';
    EXCEPTION WHEN check_violation THEN
        RAISE NOTICE '[OK] CHECK vehiculos.categoria rechazó valor fuera de catálogo (MOTOCICLETA).';
    END;

    -- 4. Probar CHECK tarifa_diaria <= 0 en vehiculos
    BEGIN
        INSERT INTO vehiculos (placa, marca, modelo, anio, categoria, color, tarifa_diaria)
        VALUES ('M 999002', 'Suzuki', 'Swift', 2024, 'SEDAN', 'Azul', 0.00);
        RAISE EXCEPTION 'ERROR: Debió fallar tarifa_diaria <= 0';
    EXCEPTION WHEN check_violation THEN
        RAISE NOTICE '[OK] CHECK vehiculos.tarifa_diaria > 0 rechazó tarifa 0.00.';
    END;

    -- 5. Probar CHECK fecha_fin > fecha_inicio en alquileres
    BEGIN
        INSERT INTO alquileres (id_cliente, id_vehiculo, fecha_inicio, fecha_fin, tarifa_diaria_acordada)
        VALUES (1, 1, '2026-12-10', '2026-12-10', 35.00);
        RAISE EXCEPTION 'ERROR: Debió fallar fecha_fin <= fecha_inicio';
    EXCEPTION WHEN check_violation THEN
        RAISE NOTICE '[OK] CHECK alquileres(fecha_fin > fecha_inicio) rechazó rango inválido.';
    END;

    -- 6. Probar CHECK deposito_garantia < 0 en alquileres
    BEGIN
        INSERT INTO alquileres (id_cliente, id_vehiculo, fecha_inicio, fecha_fin, tarifa_diaria_acordada, deposito_garantia)
        VALUES (1, 1, '2026-12-10', '2026-12-12', 35.00, -10.00);
        RAISE EXCEPTION 'ERROR: Debió fallar deposito_garantia < 0';
    EXCEPTION WHEN check_violation THEN
        RAISE NOTICE '[OK] CHECK alquileres.deposito_garantia >= 0 rechazó depósito negativo.';
    END;

    -- 7. Probar valores DEFAULT (estado='ACTIVO', deposito_garantia=0.00) y rollback limpio
    INSERT INTO alquileres (id_cliente, id_vehiculo, fecha_inicio, fecha_fin, tarifa_diaria_acordada)
    VALUES (1, 1, '2026-12-01', '2026-12-03', 35.00)
    RETURNING id_alquiler INTO v_id_tmp;

    PERFORM 1 FROM alquileres
     WHERE id_alquiler = v_id_tmp AND estado = 'ACTIVO' AND deposito_garantia = 0.00;
    IF NOT FOUND THEN
        RAISE EXCEPTION 'ERROR: Valores DEFAULT no se aplicaron correctamente';
    END IF;
    DELETE FROM alquileres WHERE id_alquiler = v_id_tmp;
    PERFORM setval(pg_get_serial_sequence('alquileres', 'id_alquiler'), (SELECT MAX(id_alquiler) FROM alquileres));
    RAISE NOTICE '[OK] DEFAULT alquileres(estado=ACTIVO, deposito_garantia=0.00) verificado y revertido.';

    RAISE NOTICE '=== TODAS LAS 7 PRUEBAS DE INTEGRIDAD SUPERADAS AL 100%% ===';
END $$;
