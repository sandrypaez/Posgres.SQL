-- Procedimiento almacenado para registrar pagos en MovieRental
-- Ejecutar después de crear las tablas

-- Función para registrar un pago asociado a un alquiler
CREATE OR REPLACE PROCEDURE registrar_pago(
    p_id_alquiler INT,
    p_monto NUMERIC
)
LANGUAGE plpgsql
AS $$
DECLARE
    v_alquiler_exists BOOLEAN;
    v_monto_valido BOOLEAN := FALSE;
BEGIN
    -- Verificar que el alquiler exista
    SELECT EXISTS(SELECT 1 FROM alquileres WHERE id_alquiler = p_id_alquiler) INTO v_alquiler_exists;

    IF NOT v_alquiler_exists THEN
        RAISE EXCEPTION 'El alquiler con ID % no existe.', p_id_alquiler;
    END IF;

    -- Verificar que el monto sea positivo
    IF p_monto <= 0 THEN
        RAISE EXCEPTION 'El monto debe ser positivo. Monto proporcionado: %', p_monto;
    END IF;

    -- Iniciar transacción
    BEGIN
        -- Insertar el pago
        INSERT INTO pagos (id_alquiler, monto, fecha_pago)
        VALUES (p_id_alquiler, p_monto, CURRENT_DATE);

        -- Confirmar transacción
        COMMIT;

        RAISE NOTICE 'Pago registrado exitosamente para el alquiler ID % con monto %.', p_id_alquiler, p_monto;
    EXCEPTION
        WHEN OTHERS THEN
            -- Revertir en caso de error
            ROLLBACK;
            RAISE EXCEPTION 'Error al registrar el pago: %', SQLERRM;
    END;
END;
$$;

-- Ejemplos de uso del procedimiento
-- CALL registrar_pago(1, 10.00); -- Pago válido
-- CALL registrar_pago(999, 5.00); -- Alquiler inexistente (error)
-- CALL registrar_pago(1, -5.00); -- Monto negativo (error)
