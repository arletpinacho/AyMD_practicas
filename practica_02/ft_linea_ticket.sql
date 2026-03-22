-- =====================================================
--                TABLA DE HECHOS
-- =====================================================

-- Creación de la tabla de hechos de ventas
CREATE TABLE hechos_ventas (
	id_ticket INT,
	id_tienda INT,
	id_producto INT,
	id_fecha INT,
	id_hora INT,
	numero_linea INT,
	cantidad INT,
	pvp DOUBLE PRECISION,
	total DOUBLE PRECISION,

	PRIMARY KEY (id_ticket, numero_linea, id_tienda, id_producto, id_fecha, id_hora),
	
	FOREIGN KEY (id_ticket) REFERENCES dimension_ticket(id_ticket),
	FOREIGN KEY (id_tienda) REFERENCES dimension_tienda(id_tienda),
	FOREIGN KEY (id_producto) REFERENCES dimension_producto(id_producto),
	FOREIGN KEY (id_fecha) REFERENCES dimension_fecha(id_fecha),
	FOREIGN KEY (id_hora) REFERENCES dimension_hora(id_hora)
);


-- -----------------------------------------------------
-- Poblar la tabla de hechos
-- -----------------------------------------------------
INSERT INTO hechos_ventas (
	id_ticket,
	id_tienda,
	id_producto,
	id_fecha,
	id_hora,
	numero_linea,
	cantidad,
	pvp,
	total
)
SELECT
	dt.id_ticket,
	dti.id_tienda,
	dp.id_producto,
	df.id_fecha,
	dh.id_hora,
	ltl.numero_linea,
	ltl.cantidad,
	ltl.pvp,
	ltl.cantidad * ltl.pvp
FROM linea_ticket_local ltl

JOIN ticket_local tl
	ON ltl.ticket = tl.numero_ticket

JOIN dimension_ticket dt
	ON tl.numero_ticket = dt.num_ticket

JOIN dimension_tienda dti
	ON tl.tienda = dti.codigo

JOIN dimension_producto dp
	ON ltl.producto = dp.codigo

JOIN dimension_fecha df
	ON CAST(SUBSTRING(tl.fecha, 9, 2) AS INT) = df.dia
	AND CAST(SUBSTRING(tl.fecha, 6, 2) AS INT) = df.mes
	AND CAST(SUBSTRING(tl.fecha, 1, 4) AS INT) = df.anio

JOIN dimension_hora dh
	ON CAST(SUBSTRING(tl.hora, 1, 2) AS INT) = dh.hora
	AND CAST(SUBSTRING(tl.hora, 4, 2) AS INT) = dh.minuto
	AND CAST(SUBSTRING(tl.hora, 7, 2) AS INT) = dh.seg;


-- -----------------------------------------------------
-- Verificación de datos cargados
-- -----------------------------------------------------
SELECT * 
FROM hechos_ventas
LIMIT 10;