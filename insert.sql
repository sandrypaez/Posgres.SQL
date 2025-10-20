-- Insertar datos en la base de datos MovieRental
-- Ejecutar después de crear las tablas con db.sql

-- Insertar categorías
INSERT INTO categorias (nombre) VALUES
('Acción'),
('Comedia'),
('Drama'),
('Terror'),
('Ciencia Ficción'),
('Romance'),
('Animación');

-- Insertar películas
INSERT INTO peliculas (titulo, descripcion, anio_lanzamiento, duracion, precio_alquiler, id_categoria) VALUES
('The Dark Knight', 'Batman enfrenta al Joker en Gotham.', 2008, 152, 5.99, 1),
('Inception', 'Un ladrón entra en los sueños para robar secretos.', 2010, 148, 6.50, 5),
('Pulp Fiction', 'Historias entrelazadas de crimen y violencia.', 1994, 154, 4.99, 1),
('Forrest Gump', 'La vida extraordinaria de un hombre simple.', 1994, 142, 5.50, 3),
('The Shawshank Redemption', 'Dos hombres en prisión forjan una amistad.', 1994, 142, 5.99, 3),
('The Godfather', 'La saga de una familia mafiosa.', 1972, 175, 6.99, 3),
('Star Wars: A New Hope', 'La lucha contra el Imperio Galáctico.', 1977, 121, 5.99, 5),
('Toy Story', 'Juguetes que cobran vida cuando no hay humanos.', 1995, 81, 4.50, 7),
('The Matrix', 'Un hacker descubre la realidad virtual.', 1999, 136, 6.00, 5),
('Titanic', 'Un romance en el barco más famoso.', 1997, 195, 5.99, 6),
('Jurassic Park', 'Dinosaurios resucitados en una isla.', 1993, 127, 5.50, 5),
('The Lion King', 'Un león joven aprende a ser rey.', 1994, 88, 4.99, 7),
('Gladiator', 'Un general romano busca venganza.', 2000, 155, 6.50, 1),
('Schindler''s List', 'La historia de Oskar Schindler en la WWII.', 1993, 195, 6.99, 3),
('The Avengers', 'Superhéroes unen fuerzas contra un villano.', 2012, 143, 7.00, 1);

-- Insertar sucursales
INSERT INTO sucursales (nombre, direccion, telefono) VALUES
('Sucursal Centro', 'Calle Principal 123, Ciudad Central', '555-0101'),
('Sucursal Norte', 'Avenida Norte 456, Ciudad Norte', '555-0202'),
('Sucursal Sur', 'Boulevard Sur 789, Ciudad Sur', '555-0303'),
('Sucursal Este', 'Calle Este 101, Ciudad Este', '555-0404'),
('Sucursal Oeste', 'Avenida Oeste 202, Ciudad Oeste', '555-0505');

-- Insertar clientes
INSERT INTO clientes (nombre, apellido, email, telefono, direccion, fecha_registro) VALUES
('Juan', 'Pérez', 'juan.perez@email.com', '555-1001', 'Calle 1, Ciudad', '2023-01-15'),
('María', 'García', 'maria.garcia@email.com', '555-1002', 'Calle 2, Ciudad', '2023-02-20'),
('Carlos', 'López', 'carlos.lopez@email.com', '555-1003', 'Calle 3, Ciudad', '2023-03-10'),
('Ana', 'Martínez', 'ana.martinez@email.com', '555-1004', 'Calle 4, Ciudad', '2023-04-05'),
('Luis', 'Rodríguez', 'luis.rodriguez@email.com', '555-1005', 'Calle 5, Ciudad', '2023-05-12'),
('Elena', 'Hernández', 'elena.hernandez@email.com', '555-1006', 'Calle 6, Ciudad', '2023-06-18'),
('Miguel', 'González', 'miguel.gonzalez@email.com', '555-1007', 'Calle 7, Ciudad', '2023-07-22'),
('Sofia', 'Díaz', 'sofia.diaz@email.com', '555-1008', 'Calle 8, Ciudad', '2023-08-30'),
('Diego', 'Morales', 'diego.morales@email.com', '555-1009', 'Calle 9, Ciudad', '2023-09-14'),
('Laura', 'Ortiz', 'laura.ortiz@email.com', '555-1010', 'Calle 10, Ciudad', '2023-10-25');

-- Insertar inventarios (asociando películas con sucursales y cantidades)
INSERT INTO inventarios (id_pelicula, id_sucursal, cantidad) VALUES
(1, 1, 5), (1, 2, 3), (2, 1, 4), (2, 3, 2),
(3, 2, 6), (3, 4, 1), (4, 1, 3), (4, 5, 2),
(5, 3, 4), (5, 1, 2), (6, 4, 3), (6, 2, 1),
(7, 5, 5), (7, 1, 2), (8, 2, 4), (8, 3, 3),
(9, 1, 3), (9, 4, 2), (10, 5, 4), (10, 2, 1),
(11, 3, 2), (11, 1, 3), (12, 4, 5), (12, 5, 2),
(13, 2, 3), (13, 3, 1), (14, 1, 2), (14, 4, 4),
(15, 5, 3), (15, 1, 2);

-- Insertar alquileres
INSERT INTO alquileres (id_cliente, id_inventario, fecha_alquiler, fecha_devolucion, costo) VALUES
(1, 1, '2023-11-01', '2023-11-03', 5.99),
(2, 3, '2023-11-02', '2023-11-04', 6.50),
(3, 5, '2023-11-03', '2023-11-05', 4.99),
(4, 7, '2023-11-04', '2023-11-06', 5.50),
(5, 9, '2023-11-05', '2023-11-07', 5.99),
(6, 11, '2023-11-06', '2023-11-08', 6.99),
(7, 13, '2023-11-07', '2023-11-09', 5.99),
(8, 15, '2023-11-08', '2023-11-10', 4.50),
(9, 17, '2023-11-09', '2023-11-11', 6.00),
(10, 19, '2023-11-10', '2023-11-12', 5.99);

-- Insertar pagos (uno por alquiler para simplicidad)
INSERT INTO pagos (id_alquiler, monto, fecha_pago) VALUES
(1, 5.99, '2023-11-01'),
(2, 6.50, '2023-11-02'),
(3, 4.99, '2023-11-03'),
(4, 5.50, '2023-11-04'),
(5, 5.99, '2023-11-05'),
(6, 6.99, '2023-11-06'),
(7, 5.99, '2023-11-07'),
(8, 4.50, '2023-11-08'),
(9, 6.00, '2023-11-09'),
(10, 5.99, '2023-11-10');
