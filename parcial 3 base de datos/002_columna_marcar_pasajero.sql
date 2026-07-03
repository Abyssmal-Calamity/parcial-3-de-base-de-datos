-- Agrega columna es_pasajero a la tablara pasajero para distinguir tripulación de pasajeros. Por defecto FALSE 
--ya Como los 1309 registros que ya estaban en la tabla son pasajeros del Titanic por default
--pero no hay información sobre tripulación en la base de datos

es_tripulacion = FALSE

SET search_path TO titanic;

ALTER TABLE pasajero
ADD COLUMN IF NOT EXISTS es_pasajero BOOLEAN NOT NULL DEFAULT FALSE;

INSERT INTO schema_migrations (version) VALUES ('002_columna_marcar_pasajero');





