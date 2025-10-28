-- ===================================================================
-- H-3: DISEÑO Y CREACIÓN DE LA BASE DE DATOS
-- ===================================================================

-- Tabla de Countries
CREATE TABLE countries(
  id_country SERIAL PRIMARY KEY,
  name VARCHAR(100) NOT NULL
);

-- Tabla de Priorities
CREATE TABLE priorities(
  id_priority SERIAL PRIMARY KEY,
  type_name VARCHAR(100) NOT NULL
);

-- Tabla de Contact Requests
CREATE TABLE contact_request(
  id_email VARCHAR(100) PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  detail VARCHAR(100) NOT NULL,
  physical_address VARCHAR(100) NOT NULL,
  
  id_priority INTEGER NOT NULL REFERENCES priorities(id_priority),
  id_country INTEGER NOT NULL REFERENCES countries(id_country)
);

--hack 3 fin --

-- ===================================================================
-- H-4: Script SQL para Operaciones CRUD
-- ===================================================================

-- Inserción de Registros (INSERT)
INSERT INTO countries (name) VALUES
('Venezuela'),
('Colombia'),
('Argentina'),
('México'),
('España');

INSERT INTO priorities (type_name) VALUES
('Alta'),
('Media'),
('Baja');

INSERT INTO contact_request (id_email, id_country, id_priority, name, detail, physical_address) VALUES
('sk.jin@email.com', 1, 1, 'Kim Seokjin', 'soporte tecnico por un error en la compra.', 'SCalle x, Caracas'),
('agstd.suga@email.com', 3, 2, 'Min Yoongi', 'dudas referente al proceso de compra.', 'av 25 Calle Z, Medellin'),
('j.hope@email.com', 5, 3, 'Jung Hoseok', 'calificacion del proceso de compra.', 'urb. XyZ calle 55, Barcelona');

-- Actualización de Registros (UPDATE)
UPDATE contact_request
SET
    id_priority = 2,
    detail = 'soporte tecnico por un error en la compra. (Prioridad actualizada a Media)'
WHERE
    id_email = 'sk.jin@email.com';

-- Eliminación de Registros (DELETE)
DELETE FROM contact_request
WHERE
    id_email = 'agstd.suga@email.com';


SELECT * FROM contact_request;
SELECT 'Las operaciones CRUD se han ejecutado correctamente.' AS status;

--hack 4 fin --