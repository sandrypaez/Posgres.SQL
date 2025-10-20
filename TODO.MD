# ✅ TODO.md  
## Proyecto: Gestión de Alquiler de Películas (MovieRental)
**Skill:** PostgreSQL  
**Objetivo:** Diseñar y desarrollar una base de datos completa para gestionar el alquiler de películas, cumpliendo con los requerimientos de clientes, películas, categorías, sucursales, pagos y alquileres.

---

## ✅ TODO.md
## Proyecto: Gestión de Alquiler de Películas (MovieRental)
**Skill:** PostgreSQL
**Objetivo:** Diseñar y desarrollar una base de datos completa para gestionar el alquiler de películas, cumpliendo con los requerimientos de clientes, películas, categorías, sucursales, pagos y alquileres.

---

## 🧱 FASE 1: MODELADO (Modelo E-R)

### 🎯 Objetivo
Diseñar un modelo Entidad-Relación que represente todas las entidades, atributos y relaciones del sistema.

### 🔹 Tareas
- [x] Identificar entidades principales:
  - Cliente
  - Película
  - Categoría
  - Alquiler
  - Pago
  - Sucursal
  - Inventario
- [x] Definir atributos para cada entidad.
- [x] Establecer relaciones y cardinalidades.
- [x] Asegurar normalización hasta **3FN**.
- [x] Dibujar el diagrama E-R en una herramienta (Lucidchart, Draw.io o DBeaver).
- [x] Exportar en alta resolución (`.png` o `.pdf`).
- [x] Guardar como: `modelo_ER_movierental.png`.

---

## 🧩 FASE 2: ESTRUCTURA DE LA BASE DE DATOS (`db.sql`)

### 🎯 Objetivo
Definir la estructura completa de la base de datos en PostgreSQL.

### 🔹 Tareas
- [x] Crear archivo `db.sql`.
- [x] Incluir sentencia `CREATE DATABASE movierental;`
- [x] Crear las siguientes tablas:
  - [x] `clientes`
  - [x] `categorias`
  - [x] `peliculas`
  - [x] `sucursales`
  - [x] `inventarios`
  - [x] `alquileres`
  - [x] `pagos`
- [x] Definir claves primarias (`PRIMARY KEY`).
- [x] Definir claves foráneas (`FOREIGN KEY`).
- [x] Agregar restricciones:
  - [x] `NOT NULL`
  - [x] `UNIQUE`
  - [x] `CHECK`
- [x] Incluir comentarios descriptivos por tabla.
- [x] Probar la creación de la base de datos en PostgreSQL.

---

## 🧠 FASE 3: INSERCIÓN DE DATOS (`insert.sql`)

### 🎯 Objetivo
Agregar datos representativos y coherentes para pruebas y análisis.

### 🔹 Tareas
- [x] Crear archivo `insert.sql`.
- [x] Insertar:
  - [x] Al menos **10 clientes**.
  - [x] Al menos **15 películas** (géneros variados).
  - [x] Al menos **10 registros de alquileres y pagos**.
  - [x] Al menos **5 sucursales**.
  - [x] Inventarios relacionados.
- [x] Usar datos realistas (nombres, películas, fechas, montos).
- [x] Verificar integridad referencial entre las tablas.
- [x] Probar los `INSERT` ejecutando el script en PostgreSQL.

---

## 🔍 FASE 4: CONSULTAS SQL (`consultas.sql`)

### 🎯 Objetivo
Crear consultas útiles para análisis y reportes del sistema.

### 🔹 Tareas
- [x] Crear archivo `consultas.sql`.
- [x] Incluir las siguientes 8 consultas:

1. [x] Calcular los ingresos generados por cada sucursal en el último mes.
2. [x] Consultar el cliente con el mayor monto total de pagos realizados.
3. [x] Obtener el porcentaje de películas alquiladas por género.
4. [x] Identificar las sucursales con mayor número de transacciones de alquiler.
5. [x] Listar todas las películas disponibles para alquiler (título, género, precio).
6. [x] Obtener el historial de alquileres de un cliente específico (con fechas y títulos).
7. [x] Consultar películas con precios de alquiler superiores a un valor dado.
8. [x] Listar películas lanzadas en los últimos 5 años disponibles para alquiler.

- [x] Comprobar que todas las consultas funcionan correctamente.
- [x] Incluir comentarios explicando la lógica de cada consulta.

---

## ⚙️ FASE 5: PROCEDIMIENTO ALMACENADO (`procedimiento_pago.sql`)

### 🎯 Objetivo
Implementar un procedimiento almacenado con control de transacciones.

### 🔹 Tareas
- [x] Crear archivo `procedimiento_pago.sql`.
- [x] Definir el procedimiento:
  `registrar_pago(cliente_id INT, monto NUMERIC)`
- [x] Incluir validaciones:
  - [x] Verificar que el cliente exista.
  - [x] Verificar que el monto sea positivo.
- [x] Usar estructura de transacción:
  - [x] `BEGIN`
  - [x] `COMMIT`
  - [x] `ROLLBACK`
- [x] Insertar el registro del pago si todo es válido.
- [x] Mostrar mensajes de error o éxito según el resultado.
- [x] Probar la ejecución con diferentes escenarios (cliente inexistente, monto negativo, etc.).

---

## 📘 FASE 6: DOCUMENTACIÓN (`README.md`)

### 🎯 Objetivo
Documentar todo el proyecto para facilitar su comprensión y ejecución.

### 🔹 Tareas
- [x] Crear archivo `README.md`.
- [x] Incluir:
  - [x] Descripción general del proyecto.
  - [x] Imagen del modelo E-R.
  - [x] Instrucciones para importar y ejecutar los archivos SQL:
    1. Crear base de datos `movierental`.
    2. Ejecutar `db.sql`.
    3. Ejecutar `insert.sql`.
    4. Ejecutar `consultas.sql`.
  - [x] Explicación de las consultas y del procedimiento almacenado.
  - [x] Herramientas utilizadas (PostgreSQL, DBeaver, etc.).
  - [x] Datos del autor (nombre, contacto, fecha).

---

## 🌐 FASE 7: PUBLICACIÓN EN GITHUB

### 🎯 Objetivo
Subir el proyecto completo a un repositorio y registrar el commit final.

### 🔹 Tareas
- [x] Crear repositorio llamado `movierental-postgresql`.
- [x] Subir los archivos:

├── modelo_ER_movierental.png
├── db.sql
├── insert.sql
├── consultas.sql
├── procedimiento_pago.sql
├── README.md
├── TODO.md

- [x] Realizar commit inicial:
`"Versión final del proyecto MovieRental"`
- [x] Copiar:
- [x] **URL del repositorio.**
- [x] **Hash del último commit.**
- [x] Verificar visibilidad (repositorio público).

---

## 🧾 FASE 8: VERIFICACIÓN FINAL

### 🎯 Objetivo
Asegurar que todo el proyecto esté completo, funcional y coherente.

### 🔹 Lista de verificación
- [x] Base de datos se crea correctamente.
- [x] Datos insertados sin errores.
- [x] Consultas devuelven resultados válidos.
- [x] Procedimiento almacenado funciona correctamente.
- [x] Documentación clara y completa.
- [x] Repositorio actualizado con todos los archivos.

---

## 📊 RÚBRICA DE CALIFICACIÓN

| Criterio | Descripción | Puntos |
|----------|--------------|--------|
| **1. Modelo E-R** | Correcto, completo y bien presentado | 15 |
| **2. Estructura de la Base de Datos (`db.sql`)** | Tablas con claves, restricciones y normalización | 20 |
| **3. Inserción de Datos (`insert.sql`)** | Datos representativos y coherentes | 15 |
| **4. Consultas SQL (`consultas.sql`)** | 8 consultas bien estructuradas y útiles | 20 |
| **5. Procedimiento Almacenado (`procedimiento_pago.sql`)** | Validaciones y uso de transacciones | 15 |
| **6. README.md** | Documentación clara y completa | 10 |
| **7. GitHub (Link y Hash)** | Repositorio completo y organizado | 5 |
| **TOTAL** |  | **100 pts** |

---

### 🏁 Entregables Finales
1. `modelo_ER_movierental.png`  
2. `db.sql`  
3. `insert.sql`  
4. `consultas.sql`  
5. `procedimiento_pago.sql`  
6. `README.md`  
7. `TODO.md`  
8. Link y hash de GitHub  

---

**📅 Fecha límite de entrega:**  
_(Colocar la fecha del examen o entrega oficial)_

**👤 Autor:**  
_(Tu nombre completo y grupo)_
