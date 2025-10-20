-- Consultas SQL para el proyecto MovieRental
-- Ejecutar después de insertar datos con insert.sql

-- 1. Calcular los ingresos generados por cada sucursal en el último mes
-- Suma los montos de pagos de alquileres realizados en el último mes, agrupados por sucursal
SELECT s.nombre AS sucursal, SUM(p.monto) AS ingresos_totales
FROM sucursales s
JOIN inventarios i ON s.id_sucursal = i.id_sucursal
JOIN alquileres a ON i.id_inventario = a.id_inventario
JOIN pagos p ON a.id_alquiler = p.id_alquiler
WHERE p.fecha_pago >= CURRENT_DATE - INTERVAL '1 month'
GROUP BY s.id_sucursal, s.nombre
ORDER BY ingresos_totales DESC;

-- 2. Consultar el cliente con el mayor monto total de pagos realizados
-- Suma total de pagos por cliente y selecciona el máximo
SELECT c.nombre, c.apellido, SUM(p.monto) AS total_pagos
FROM clientes c
JOIN alquileres a ON c.id_cliente = a.id_cliente
JOIN pagos p ON a.id_alquiler = p.id_alquiler
GROUP BY c.id_cliente, c.nombre, c.apellido
ORDER BY total_pagos DESC
LIMIT 1;

-- 3. Obtener el porcentaje de películas alquiladas por género
-- Calcula el porcentaje de alquileres por categoría de película
SELECT cat.nombre AS genero,
       COUNT(a.id_alquiler) AS alquileres,
       ROUND((COUNT(a.id_alquiler) * 100.0 / (SELECT COUNT(*) FROM alquileres)), 2) AS porcentaje
FROM categorias cat
LEFT JOIN peliculas pel ON cat.id_categoria = pel.id_categoria
LEFT JOIN inventarios i ON pel.id_pelicula = i.id_pelicula
LEFT JOIN alquileres a ON i.id_inventario = a.id_inventario
GROUP BY cat.id_categoria, cat.nombre
ORDER BY porcentaje DESC;

-- 4. Identificar las sucursales con mayor número de transacciones de alquiler
-- Cuenta el número de alquileres por sucursal
SELECT s.nombre AS sucursal, COUNT(a.id_alquiler) AS numero_alquileres
FROM sucursales s
JOIN inventarios i ON s.id_sucursal = i.id_sucursal
JOIN alquileres a ON i.id_inventario = a.id_inventario
GROUP BY s.id_sucursal, s.nombre
ORDER BY numero_alquileres DESC;

-- 5. Listar todas las películas disponibles para alquiler (título, género, precio)
-- Películas con inventario disponible (cantidad > 0)
SELECT pel.titulo, cat.nombre AS genero, pel.precio_alquiler
FROM peliculas pel
JOIN categorias cat ON pel.id_categoria = cat.id_categoria
JOIN inventarios i ON pel.id_pelicula = i.id_pelicula
WHERE i.cantidad > 0
GROUP BY pel.id_pelicula, pel.titulo, cat.nombre, pel.precio_alquiler
ORDER BY pel.titulo;

-- 6. Obtener el historial de alquileres de un cliente específico (con fechas y títulos)
-- Reemplazar 1 con el id_cliente deseado
SELECT a.fecha_alquiler, a.fecha_devolucion, pel.titulo
FROM alquileres a
JOIN inventarios i ON a.id_inventario = i.id_inventario
JOIN peliculas pel ON i.id_pelicula = pel.id_pelicula
WHERE a.id_cliente = 1
ORDER BY a.fecha_alquiler DESC;

-- 7. Consultar películas con precios de alquiler superiores a un valor dado
-- Reemplazar 5.00 con el precio mínimo deseado
SELECT titulo, precio_alquiler, cat.nombre AS genero
FROM peliculas pel
JOIN categorias cat ON pel.id_categoria = cat.id_categoria
WHERE precio_alquiler > 5.00
ORDER BY precio_alquiler DESC;

-- 8. Listar películas lanzadas en los últimos 5 años disponibles para alquiler
-- Películas de los últimos 5 años con inventario > 0
SELECT pel.titulo, pel.anio_lanzamiento, cat.nombre AS genero, pel.precio_alquiler
FROM peliculas pel
JOIN categorias cat ON pel.id_categoria = cat.id_categoria
JOIN inventarios i ON pel.id_pelicula = i.id_pelicula
WHERE pel.anio_lanzamiento >= EXTRACT(YEAR FROM CURRENT_DATE) - 5
  AND i.cantidad > 0
GROUP BY pel.id_pelicula, pel.titulo, pel.anio_lanzamiento, cat.nombre, pel.precio_alquiler
ORDER BY pel.anio_lanzamiento DESC;
