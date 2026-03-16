-- =====================================================
--                DIMENSION TICKET
-- =====================================================

-- Creación de la tabla de dimensión ticket
CREATE TABLE dimension_ticket (
	id_ticket SERIAL PRIMARY KEY,
	num_ticket VARCHAR(50) NOT NULL UNIQUE
);

-- -----------------------------------------------------
-- Poblar la dimensión ticket
-- -----------------------------------------------------
INSERT INTO dimension_ticket (
	num_ticket
)
SELECT DISTINCT
	numero_ticket AS num_ticket
FROM ticket_local
WHERE numero_ticket IS NOT NULL
ORDER BY numero_ticket;

-- Verificación de datos insertados
SELECT * FROM dimension_ticket limit 10;


-- =====================================================
--                DIMENSION TIENDA
-- =====================================================

-- Creación de la tabla de dimensión tienda
CREATE TABLE dimension_tienda (
	id_tienda SERIAL PRIMARY KEY,
	codigo VARCHAR(50) NOT NULL UNIQUE,
	nombre VARCHAR(50),
	direccion VARCHAR(50),
	municipio VARCHAR(50),
	provincia VARCHAR(50),
	cp VARCHAR(50)
);

-- -----------------------------------------------------
-- Poblar la dimensión tienda
-- -----------------------------------------------------
INSERT INTO dimension_tienda (
	codigo,
	nombre,
	direccion,
	municipio,
	provincia,
	cp
)
SELECT DISTINCT
	codigo,
	nombre,
	direccion,
	municipio,
	provincia,
	cp
FROM tienda_local
WHERE codigo IS NOT NULL
ORDER BY codigo;

-- Verificación de datos insertados
SELECT * FROM dimension_tienda limit 10;

-- =====================================================
--                DIMENSION PRODUCTO
-- =====================================================

-- Creación de la tabla de dimensión producto
CREATE TABLE dimension_producto (
	id_producto SERIAL PRIMARY KEY,
	codigo VARCHAR(50) NOT NULL UNIQUE,
	descripcion VARCHAR(50),
	marca VARCHAR(50),
	peso_volumen VARCHAR(50),
	tipo VARCHAR(50),
	departamento VARCHAR(50),
	fabricante VARCHAR(50),
	provincia VARCHAR(50)
);

-- -----------------------------------------------------
-- Poblar la dimensión producto
-- -----------------------------------------------------
INSERT INTO dimension_producto (
	codigo,
	descripcion,
	marca,
	peso_volumen,
	tipo,
	departamento,
	fabricante,
	provincia
)
SELECT DISTINCT
	p.codigo,
	p.descripcion,
	p.marca,
	peso_volumen,
	tipo,
	departamento,
	fabricante,
	provincia
FROM producto_local p
JOIN producto_almacen_local a
ON p.codigo = a.codigo_barras
WHERE codigo IS NOT NULL
ORDER BY codigo;

-- Verificación de datos insertados
SELECT * FROM dimension_producto limit 10;


-- =====================================================
--                DIMENSION FECHA
-- =====================================================

-- Creación de la tabla de dimensión fecha
CREATE TABLE dimension_fecha(
	id_fecha SERIAL PRIMARY KEY,
	dia INT,
	mes INT,
	anio INT
);

-- -----------------------------------------------------
-- Poblar la dimensión fecha
-- -----------------------------------------------------
INSERT INTO dimension_fecha (
	dia,
	mes,
	anio
)
SELECT DISTINCT
	CAST(SUBSTRING(fecha, 9, 2) AS INT),
	CAST(SUBSTRING(fecha, 6, 2) AS INT),
	CAST(SUBSTRING(fecha, 1, 4) AS INT)
FROM ticket_local
WHERE fecha IS NOT NULL;

-- Verificación de datos insertados
SELECT * FROM dimension_fecha limit 10;

-- =====================================================
--                DIMENSION HORA
-- =====================================================

-- Creación de la tabla de dimensión hora
CREATE TABLE dimension_hora(
	id_hora SERIAL PRIMARY KEY,
	hora INT,
	minuto INT,
	seg INT
);

-- -----------------------------------------------------
-- Poblar la dimensión hora
-- -----------------------------------------------------
INSERT INTO dimension_hora (
	hora, 
	minuto, 
	seg
)
SELECT DISTINCT
	CAST(SUBSTRING(hora,1,2) AS INT),
	CAST(SUBSTRING(hora,4,2) AS INT),
	CAST(SUBSTRING(hora,7,2) AS INT)
FROM ticket_local
WHERE hora IS NOT NULL;

-- Verificación de datos insertados
SELECT * FROM dimension_hora limit 10;