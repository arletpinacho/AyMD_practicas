-- =====================================================
--                CONSULTAS CON TABLA DE HECHOS 2
-- =====================================================

-- Ejercicio 6
SELECT mes, provincia, SUM(total) AS total
FROM hechos_ventas_dia hv
JOIN dimension_tienda dti ON hv.id_tienda = dti.id_tienda
JOIN dimension_fecha df	ON hv.id_fecha = df.id_fecha
WHERE df.anio = 2024
GROUP BY mes, provincia;

-- Ejercicio 7
SELECT mes, SUM(total) AS total
FROM hechos_ventas_dia hv
JOIN dimension_fecha df	ON hv.id_fecha = df.id_fecha
WHERE df.anio = 2024
GROUP BY mes;

-- Ejercicio 8
SELECT mes, municipio, SUM(total) AS total
FROM hechos_ventas_dia hv
JOIN dimension_tienda dti ON hv.id_tienda = dti.id_tienda
JOIN dimension_fecha df	ON hv.id_fecha = df.id_fecha
WHERE df.anio = 2024
GROUP BY mes, municipio;

-- Ejercicio 9
SELECT mes, dti.provincia, SUM(total) AS total
FROM hechos_ventas_dia hv
JOIN dimension_tienda dti ON hv.id_tienda = dti.id_tienda
JOIN dimension_producto dp ON hv.id_producto = dp.id_producto
JOIN dimension_fecha df	ON hv.id_fecha = df.id_fecha
WHERE df.anio = 2024 AND dp.provincia IN (
		'Almería', 'Cádiz', 'Córdoba', 'Granada', 'Huelva', 'Jaén', 'Málaga', 'Sevilla'
	)
GROUP BY mes, dti.provincia
ORDER BY mes, dti.provincia;