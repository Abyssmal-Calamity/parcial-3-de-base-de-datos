-- ************************************************************
-- 004-trigger-limite-pasajeros.sql
-----------------------------------

-- Evita insertar más de 1309 pasajeros en la tabla.
-- ************************************************************

SET search_path TO titanic;

CREATE OR REPLACE FUNCTION fn_impedir_nuevos_pasajeros()
RETURNS TRIGGER
LANGUAGE plpgsql
AS
$$
DECLARE
    cantidad INTEGER;
BEGIN
    SELECT COUNT(*)
    INTO cantidad
    FROM pasajero;

    IF cantidad >= 1309 THEN
        RAISE EXCEPTION
        'No puedes registrar más pasajeros: ¡el ya Titanic zarpó en 1912, preguntale a Don iceberg para mas informacion';
    END IF;

    RETURN NEW;
END;
$$;

DROP TRIGGER IF EXISTS trg_impedir_nuevos_pasajeros
ON pasajero;

CREATE TRIGGER trg_impedir_nuevos_pasajeros
BEFORE INSERT
ON pasajero
FOR EACH ROW
EXECUTE FUNCTION fn_impedir_nuevos_pasajeros();

INSERT INTO schema_migrations (version)
VALUES ('004-trigger-limite-pasajeros');

