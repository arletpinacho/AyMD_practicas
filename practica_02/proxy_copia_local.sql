-- =====================================
-- HABILITAR EXTENSION
-- =====================================

CREATE EXTENSION IF NOT EXISTS postgres_fdw;

-- =====================================
-- CREAR SERVIDOR
-- =====================================

CREATE SERVER IF NOT EXISTS servidor_backup
FOREIGN DATA WRAPPER postgres_fdw
OPTIONS (
    dbname 'practica01',
    host 'localhost',
    port '5432'
);

-- =====================================
-- USER MAPPING
-- =====================================

CREATE USER MAPPING FOR CURRENT_USER
SERVER servidor_backup
OPTIONS (
    user 'admin',
    password 'admin123'
);

-- =====================================
-- TABLA PRECIO
-- =====================================

IMPORT FOREIGN SCHEMA public
LIMIT TO (precio)
FROM SERVER servidor_backup
INTO public;

SELECT * FROM precio LIMIT 10;

CREATE TABLE precio_local AS
SELECT * FROM precio;

-- =====================================
-- TABLA PRODUCTO
-- =====================================

IMPORT FOREIGN SCHEMA public
LIMIT TO (producto)
FROM SERVER servidor_backup
INTO public;

SELECT * FROM producto LIMIT 10;

CREATE TABLE producto_local AS
SELECT * FROM producto;

-- =====================================
-- TABLA PRODUCTO_ALMACEN
-- =====================================

IMPORT FOREIGN SCHEMA public
LIMIT TO (producto_almacen)
FROM SERVER servidor_backup
INTO public;

SELECT * FROM producto_almacen LIMIT 10;

CREATE TABLE producto_almacen_local AS
SELECT * FROM producto_almacen;

-- =====================================
-- TABLA TIENDA
-- =====================================

IMPORT FOREIGN SCHEMA public
LIMIT TO (tienda)
FROM SERVER servidor_backup
INTO public;

SELECT * FROM tienda LIMIT 10;

CREATE TABLE tienda_local AS
SELECT * FROM tienda;

-- =====================================
-- TABLA TICKET
-- =====================================

IMPORT FOREIGN SCHEMA public
LIMIT TO (ticket)
FROM SERVER servidor_backup
INTO public;

SELECT * FROM ticket LIMIT 10;

CREATE TABLE ticket_local AS
SELECT * FROM ticket;

-- =====================================
-- TABLA LINEA_TICKET
-- =====================================

IMPORT FOREIGN SCHEMA public
LIMIT TO (linea_ticket)
FROM SERVER servidor_backup
INTO public;

SELECT * FROM linea_ticket LIMIT 10;

CREATE TABLE linea_ticket_local AS
SELECT * FROM linea_ticket;