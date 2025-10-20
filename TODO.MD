# ✅ TODO.md  
## Proyecto: Gestión de Alquiler de Películas (MovieRental)
**Skill:** PostgreSQL  
**Objetivo:** Diseñar y desarrollar una base de datos completa para gestionar el alquiler de películas, cumpliendo con los requerimientos de clientes, películas, categorías, sucursales, pagos y alquileres.

---

## 🧱 FASE 1: MODELADO (Modelo E-R)

### 🎯 Objetivo
Diseñar un modelo Entidad-Relación que represente todas las entidades, atributos y relaciones del sistema.

### 🔹 Tareas
- [ ] Identificar entidades principales:
  - Cliente  
  - Película  
  - Categoría  
  - Alquiler  
  - Pago  
  - Sucursal  
  - Inventario
- [ ] Definir atributos para cada entidad.
- [ ] Establecer relaciones y cardinalidades.
- [ ] Asegurar normalización hasta **3FN**.
- [ ] Dibujar el diagrama E-R en una herramienta (Lucidchart, Draw.io o DBeaver).
- [ ] Exportar en alta resolución (`.png` o `.pdf`).
- [ ] Guardar como: `modelo_ER_movierental.png`.

---

## 🧩 FASE 2: ESTRUCTURA DE LA BASE DE DATOS (`db.sql`)

### 🎯 Objetivo
Definir la estructura completa de la base de datos en PostgreSQL.

### 🔹 Tareas
- [ ] Crear archivo `db.sql`.
- [ ] Incluir sentencia `CREATE DATABASE movierental;`
- [ ] Crear las siguientes tablas:
  - [ ] `clientes`
  - [ ] `categorias`
  - [ ] `peliculas`
  - [ ] `sucursales`
  - [ ] `inventarios`
  - [ ] `alquileres`
  - [ ] `pagos`
- [ ] Definir claves primarias (`PRIMARY KEY`).
- [ ] Definir claves foráneas (`FOREIGN KEY`).
- [ ] Agregar restricciones:
  - [ ] `NOT NULL`
  - [ ] `UNIQUE`
  - [ ] `CHECK`
- [ ] Incluir comentarios descriptivos por tabla.
- [ ] Probar la creación de la base de datos en PostgreSQL.

---

## 🧠 FASE 3: INSERCIÓN DE DATOS (`insert.sql`)

### 🎯 Objetivo
Agregar datos representativos y coherentes para pruebas y análisis.

### 🔹 Tareas
- [ ] Crear archivo `insert.sql`.
- [ ] Insertar:
  - [ ] Al menos **10 clientes**.
  - [ ] Al menos **15 películas** (géneros variados).
  - [ ] Al menos **10 registros de alquileres y pagos**.
  - [ ] Al menos **5 sucursales**.
  - [ ] Inventarios relacionados.
- [ ] Usar datos realistas (nombres, películas, fechas, montos).
- [ ] Verificar integridad referencial entre las tablas.
- [ ] Probar los `INSERT` ejecutando el script en PostgreSQL.

---

## 🔍 FASE 4: CONSULTAS SQL (`consultas.sql`)

### 🎯 Objetivo
Crear consultas útiles para análisis y reportes del sistema.

### 🔹 Tareas
- [ ] Crear archivo `consultas.sql`.
- [ ] Incluir las siguientes 8 consultas:

1. [ ] Calcular los ingresos generados por cada sucursal en el último mes.  
2. [ ] Consultar el cliente con el mayor monto total de pagos realizados.  
3. [ ] Obtener el porcentaje de películas alquiladas por género.  
4. [ ] Identificar las sucursales con mayor número de transacciones de alquiler.  
5. [ ] Listar todas las películas disponibles para alquiler (título, género, precio).  
6. [ ] Obtener el historial de alquileres de un cliente específico (con fechas y títulos).  
7. [ ] Consultar películas con precios de alquiler superiores a un valor dado.  
8. [ ] Listar películas lanzadas en los últimos 5 años disponibles para alquiler.  

- [ ] Comprobar que todas las consultas funcionan correctamente.
- [ ] Incluir comentarios explicando la lógica de cada consulta.

---

## ⚙️ FASE 5: PROCEDIMIENTO ALMACENADO (`procedimiento_pago.sql`)

### 🎯 Objetivo
Implementar un procedimiento almacenado con control de transacciones.

### 🔹 Tareas
- [ ] Crear archivo `procedimiento_pago.sql`.
- [ ] Definir el procedimiento:  
  `registrar_pago(cliente_id INT, monto NUMERIC)`
- [ ] Incluir validaciones:
  - [ ] Verificar que el cliente exista.
  - [ ] Verificar que el monto sea positivo.
- [ ] Usar estructura de transacción:
  - [ ] `BEGIN`
  - [ ] `COMMIT`
  - [ ] `ROLLBACK`
- [ ] Insertar el registro del pago si todo es válido.
- [ ] Mostrar mensajes de error o éxito según el resultado.
- [ ] Probar la ejecución con diferentes escenarios (cliente inexistente, monto negativo, etc.).

---

## 📘 FASE 6: DOCUMENTACIÓN (`README.md`)

### 🎯 Objetivo
Documentar todo el proyecto para facilitar su comprensión y ejecución.

### 🔹 Tareas
- [ ] Crear archivo `README.md`.
- [ ] Incluir:
  - [ ] Descripción general del proyecto.
  - [ ] Imagen del modelo E-R.
  - [ ] Instrucciones para importar y ejecutar los archivos SQL:
    1. Crear base de datos `movierental`.
    2. Ejecutar `db.sql`.
    3. Ejecutar `insert.sql`.
    4. Ejecutar `consultas.sql`.
  - [ ] Explicación de las consultas y del procedimiento almacenado.
  - [ ] Herramientas utilizadas (PostgreSQL, DBeaver, etc.).
  - [ ] Datos del autor (nombre, contacto, fecha).

---

## 🌐 FASE 7: PUBLICACIÓN EN GITHUB

### 🎯 Objetivo
Subir el proyecto completo a un repositorio y registrar el commit final.

### 🔹 Tareas
- [ ] Crear repositorio llamado `movierental-postgresql`.
- [ ] Subir los archivos:

├── modelo_ER_movierental.png
├── db.sql
├── insert.sql
├── consultas.sql
├── procedimiento_pago.sql
├── README.md
├── TODO.md

- [ ] Realizar commit inicial:
`"Versión final del proyecto MovieRental"`
- [ ] Copiar:
- [ ] **URL del repositorio.**
- [ ] **Hash del último commit.**
- [ ] Verificar visibilidad (repositorio público).

---

## 🧾 FASE 8: VERIFICACIÓN FINAL

### 🎯 Objetivo
Asegurar que todo el proyecto esté completo, funcional y coherente.

### 🔹 Lista de verificación
- [ ] Base de datos se crea correctamente.
- [ ] Datos insertados sin errores.
- [ ] Consultas devuelven resultados válidos.
- [ ] Procedimiento almacenado funciona correctamente.
- [ ] Documentación clara y completa.
- [ ] Repositorio actualizado con todos los archivos.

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
