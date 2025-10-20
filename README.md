# Proyecto: Gestión de Alquiler de Películas (MovieRental)

## Descripción General
Este proyecto implementa una base de datos completa en PostgreSQL para gestionar el alquiler de películas. Incluye entidades como clientes, películas, categorías, alquileres, pagos, sucursales e inventarios. El sistema permite realizar operaciones de alquiler, pagos y consultas analíticas.

## Modelo Entidad-Relación (E-R)

### Diagrama Textual E-R
```
+----------------+       +----------------+       +----------------+
|   clientes     |       |   categorias   |       |   peliculas    |
+----------------+       +----------------+       +----------------+
| id_cliente (PK)|       | id_categoria(PK|       | id_pelicula(PK)|
| nombre         |       | nombre         |       | titulo         |
| apellido       |       |                |       | descripcion    |
| email          |       |                |       | anio_lanzamiento|
| telefono       |       |                |       | duracion       |
| direccion      |       |                |       | precio_alquiler|
| fecha_registro |       |                |       | id_categoria(FK|
+----------------+       +----------------+       +----------------+
         |                        |                        |
         | 1..*                   1..*                      | 1..*
         |                        |                        |
+----------------+       +----------------+       +----------------+
|   alquileres   |       |   sucursales   |       |  inventarios   |
+----------------+       +----------------+       +----------------+
| id_alquiler(PK)|       | id_sucursal(PK)|       |id_inventario(PK|
| id_cliente (FK)|       | nombre         |       | id_pelicula(FK)|
| id_inventario(FK|       | direccion      |       | id_sucursal(FK)|
| fecha_alquiler |       | telefono       |       | cantidad       |
| fecha_devolucion|      |                |       |                |
| costo          |       +----------------+       +----------------+
+----------------+                                |
         |                                        |
         | 1..*                                    |
         |                                         |
+----------------+                                 |
|    pagos       |                                 |
+----------------+                                 |
| id_pago (PK)   |                                 |
| id_alquiler(FK)|                                 |
| monto          |                                 |
| fecha_pago     |                                 |
+----------------+                                 |
```

### Relaciones
- Un cliente puede tener múltiples alquileres (1:N)
- Una categoría puede tener múltiples películas (1:N)
- Una película puede estar en múltiples inventarios (1:N)
- Una sucursal puede tener múltiples inventarios (1:N)
- Un inventario pertenece a una película y una sucursal (N:1, N:1)
- Un alquiler pertenece a un cliente y un inventario (N:1, N:1)
- Un pago pertenece a un alquiler (N:1)

## Instrucciones de Instalación y Ejecución

### Prerrequisitos
- PostgreSQL instalado y configurado
- Acceso a psql o una herramienta como DBeaver

### Pasos para Ejecutar
1. Crear la base de datos y tablas:
   ```sql
   psql -U postgres -f db.sql
   ```
   O ejecutar el contenido de `db.sql` en psql.

2. Insertar datos de prueba:
   ```sql
   psql -U postgres -d movierental -f insert.sql
   ```
   O ejecutar el contenido de `insert.sql` en la base de datos `movierental`.

3. Ejecutar consultas:
   ```sql
   psql -U postgres -d movierental -f consultas.sql
   ```
   O ejecutar individualmente las consultas en `consultas.sql`.

4. Crear el procedimiento almacenado:
   ```sql
   psql -U postgres -d movierental -f procedimiento_pago.sql
   ```
   O ejecutar el contenido de `procedimiento_pago.sql` en la base de datos.

## Consultas SQL

### 1. Ingresos por Sucursal en el Último Mes
Calcula los ingresos totales de cada sucursal basados en pagos del último mes.

### 2. Cliente con Mayor Monto de Pagos
Identifica al cliente que ha realizado el mayor monto total en pagos.

### 3. Porcentaje de Películas Alquiladas por Género
Muestra el porcentaje de alquileres por categoría de película.

### 4. Sucursales con Mayor Número de Alquileres
Lista las sucursales ordenadas por número de transacciones de alquiler.

### 5. Películas Disponibles para Alquiler
Lista películas con inventario disponible, incluyendo título, género y precio.

### 6. Historial de Alquileres de un Cliente
Muestra el historial de alquileres de un cliente específico (modificar ID en la consulta).

### 7. Películas con Precio Superior a un Valor
Lista películas con precio de alquiler mayor a un valor dado (modificar precio en la consulta).

### 8. Películas Lanzadas en los Últimos 5 Años Disponibles
Lista películas recientes (últimos 5 años) con inventario disponible.

## Procedimiento Almacenado: registrar_pago

### Descripción
El procedimiento `registrar_pago(id_alquiler INT, monto NUMERIC)` registra un pago para un alquiler existente.

### Validaciones
- Verifica que el alquiler exista.
- Verifica que el monto sea positivo.

### Uso de Transacciones
- Utiliza `BEGIN` y `COMMIT` para asegurar atomicidad.
- En caso de error, realiza `ROLLBACK` y lanza una excepción.

### Ejemplos
```sql
CALL registrar_pago(1, 10.00); -- Pago exitoso
CALL registrar_pago(999, 5.00); -- Error: alquiler inexistente
CALL registrar_pago(1, -5.00); -- Error: monto negativo
```

## Herramientas Utilizadas
- PostgreSQL: Sistema de gestión de base de datos
- DBeaver: Herramienta para diseño y gestión de bases de datos
- Git: Control de versiones
- GitHub: Repositorio remoto

## Autor
- Nombre: [Tu Nombre Completo]
- Grupo: [Tu Grupo]
- Fecha: [Fecha Actual]

## Repositorio GitHub
- URL: [URL del repositorio]
- Hash del último commit: [Hash del commit]
