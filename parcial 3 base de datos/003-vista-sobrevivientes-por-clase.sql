-- ************************************************************
-- c
-----------------------------------------

-- Crea una vista con el total de pasajeros y sobrevivientes
-- por clase.
-- ************************************************************

SET search_path TO titanic;

CREATE OR REPLACE VIEW vista_sobrevivientes_por_clase AS
SELECT
    c.descripcion_clase,
    COUNT(p.passengerid) AS total_pasajeros,
    COUNT(
        CASE
            WHEN p.sobrevivio = TRUE THEN 1
        END
    ) AS total_sobrevivientes
FROM clase c
LEFT JOIN pasajero p
    ON c.clase = p.clase
GROUP BY
    c.descripcion_clase
ORDER BY
    c.descripcion_clase;

INSERT INTO schema_migrations (version)
VALUES ('003-vista-sobrevivientes-por-clase');
