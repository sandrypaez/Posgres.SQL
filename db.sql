-- Crear la base de datos MovieRental
CREATE DATABASE movierental;

-- Conectar a la base de datos (en psql, ejecutar \c movierental; después de crear)
-- \c movierental;

-- Tabla de clientes
-- Almacena información de los clientes que alquilan películas
CREATE TABLE clientes (
    id_cliente SERIAL PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    apellido VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    telefono VARCHAR(20),
    direccion TEXT,
    fecha_registro DATE NOT NULL DEFAULT CURRENT_DATE,
    CHECK (email LIKE '%@%')
);

-- Tabla de categorías
-- Clasifica las películas por género o tipo
CREATE TABLE categorias (
    id_categoria SERIAL PRIMARY KEY,
    nombre VARCHAR(50) UNIQUE NOT NULL
);

-- Tabla de películas
-- Contiene detalles de las películas disponibles
CREATE TABLE peliculas (
    id_pelicula SERIAL PRIMARY KEY,
    titulo VARCHAR(100) NOT NULL,
    descripcion TEXT,
    anio_lanzamiento INTEGER NOT NULL CHECK (anio_lanzamiento >= 1900),
    duracion INTEGER CHECK (duracion > 0),
    precio_alquiler NUMERIC(5,2) NOT NULL CHECK (precio_alquiler > 0),
    id_categoria INTEGER REFERENCES categorias(id_categoria) ON DELETE SET NULL
);

-- Tabla de sucursales
-- Representa las tiendas o sucursales donde se alquilan películas
CREATE TABLE sucursales (
    id_sucursal SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    direccion TEXT NOT NULL,
    telefono VARCHAR(20)
);

-- Tabla de inventarios
-- Gestiona el stock de películas en cada sucursal
CREATE TABLE inventarios (
    id_inventario SERIAL PRIMARY KEY,
    id_pelicula INTEGER NOT NULL REFERENCES peliculas(id_pelicula) ON DELETE CASCADE,
    id_sucursal INTEGER NOT NULL REFERENCES sucursales(id_sucursal) ON DELETE CASCADE,
    cantidad INTEGER NOT NULL CHECK (cantidad >= 0),
    UNIQUE (id_pelicula, id_sucursal)
);

-- Tabla de alquileres
-- Registra los alquileres realizados por clientes
CREATE TABLE alquileres (
    id_alquiler SERIAL PRIMARY KEY,
    id_cliente INTEGER NOT NULL REFERENCES clientes(id_cliente) ON DELETE CASCADE,
    id_inventario INTEGER NOT NULL REFERENCES inventarios(id_inventario) ON DELETE CASCADE,
    fecha_alquiler DATE NOT NULL DEFAULT CURRENT_DATE,
    fecha_devolucion DATE,
    costo NUMERIC(5,2) NOT NULL CHECK (costo > 0),
    CHECK (fecha_devolucion IS NULL OR fecha_devolucion >= fecha_alquiler)
);

-- Tabla de pagos
-- Registra los pagos asociados a los alquileres
CREATE TABLE pagos (
    id_pago SERIAL PRIMARY KEY,
    id_alquiler INTEGER NOT NULL REFERENCES alquileres(id_alquiler) ON DELETE CASCADE,
    monto NUMERIC(5,2) NOT NULL CHECK (monto > 0),
    fecha_pago DATE NOT NULL DEFAULT CURRENT_DATE
);
