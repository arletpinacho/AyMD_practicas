-- =====================================================
--                TABLA DE HECHOS 2
-- =====================================================

-- Creación de la tabla de hechos de ventas
CREATE TABLE hechos_ventas_dia (
	id_tienda INT,
	id_producto INT,
	id_fecha INT,
	cantidad INT,
	pvp DOUBLE PRECISION,
	tickets INT,
	total DOUBLE PRECISION,

	PRIMARY KEY (id_tienda, id_producto, id_fecha),
	
	FOREIGN KEY (id_tienda) REFERENCES dimension_tienda(id_tienda),
	FOREIGN KEY (id_producto) REFERENCES dimension_producto(id_producto),
	FOREIGN KEY (id_fecha) REFERENCES dimension_fecha(id_fecha)
);


-- -----------------------------------------------------
-- Poblar la tabla de hechos por dia
-- -----------------------------------------------------
INSERT INTO hechos_ventas_dia (
	id_tienda,
	id_producto,
	id_fecha,
	cantidad,
	pvp,
	tickets,
	total
)
SELECT
	dti.id_tienda,
	dp.id_producto,
	df.id_fecha,
	-- total de unidades vendidas por tienda y producto en un día
	SUM(ltl.cantidad),
	-- precio proemdio del producto (pvp puede cambiar a lo largo del tiempo)
	AVG(ltl.pvp),
	-- número de tickets distintos
	COUNT(DISTINCT ltl.ticket),
	-- total
	SUM(ltl.cantidad * ltl.pvp)
FROM linea_ticket_local ltl

JOIN ticket_local tl
	ON ltl.ticket = tl.numero_ticket

JOIN dimension_tienda dti
	ON tl.tienda = dti.codigo

JOIN dimension_producto dp
	ON ltl.producto = dp.codigo

JOIN dimension_fecha df
	ON CAST(SUBSTRING(tl.fecha, 9, 2) AS INT) = df.dia
	AND CAST(SUBSTRING(tl.fecha, 6, 2) AS INT) = df.mes
	AND CAST(SUBSTRING(tl.fecha, 1, 4) AS INT) = df.anio
	
GROUP BY 
	dti.id_tienda,
	dp.id_producto,
	df.id_fecha;
-- -----------------------------------------------------
-- Verificación de datos cargados
-- -----------------------------------------------------
SELECT * 
FROM hechos_ventas_dia
LIMIT 10;
