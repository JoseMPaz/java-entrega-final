# java-entrega-final
API REST desarrollada con Java y Spring Boot para la gestión de productos, categorías y pedidos (Proyecto Final - Talento Tech).

## Requisitos previos
* Java 17 o superior
* MySQL Server ejecutándose en el puerto `3306`

## 1. Configuración de la Base de Datos
Ingresar a MySQL desde la terminal:
```bash
mysql -u root -p
# Contraseña: root
```

Crear la base de datos vacía:
```sql
CREATE DATABASE bikes_store;
EXIT;
```
> **Nota:** Las tablas se crean automáticamente con JPA/Hibernate al iniciar el servidor por primera vez. Una vez levantado el backend, ejecutar lo siguiente en MySQL para cargar las categorías iniciales:
```sql
USE bikes_store;
INSERT INTO categoria (nombre) VALUES ('Bicicletas'), ('Repuestos'), ('Accesorios');
EXIT;
```

## 2. Cómo ejecutar el Backend
En una terminal dentro de la carpeta raíz del proyecto:
```bash
chmod +x run.sh
./run.sh
```
*(En Windows ejecutar: `mvnw.cmd spring-boot:run`)*

El servidor quedará disponible en `http://localhost:8080`.

## 3. Cómo ejecutar el Frontend
Para evitar bloqueos de CORS al consumir la API, abrir la carpeta `front` mediante un servidor local en el puerto `5500`:
* **Con VS Code:** Clic derecho sobre `front/index.html` -> **Open with Live Server**.
* **Con Python (desde la terminal):**
  ```bash
  cd front
  python3 -m http.server 5500
  ```
Luego abrir en el navegador: `http://localhost:5500`

## 4. Pruebas automatizadas
Con el servidor backend en ejecución, correr en otra terminal:
```bash
chmod +x pruebas_curl.sh
./pruebas_curl.sh
```

## 5. Lista de Endpoints

### Productos (`/productos`)
* `GET /productos` — Lista todos los productos (`200 OK`)
* `GET /productos/{id}` — Obtiene un producto por su ID (`200 OK` / `404 Not Found`)
* `GET /productos?nombre={texto}` — Busca productos por coincidencia en el nombre (`200 OK`)
* `GET /productos/categoria/{categoria}` — Filtra productos por nombre de categoría (`200 OK`)
* `GET /productos/con-categoria` — Lista productos junto con el nombre de su categoría (`200 OK`)
* `GET /productos/valor-inventario` — Devuelve el valor total monetario del inventario (`200 OK`)
* `POST /productos` — Crea un nuevo producto (`201 Created` / `400 Bad Request` / `409 Conflict`)
* `PUT /productos/{id}` — Actualiza un producto existente (`200 OK` / `400 Bad Request` / `404 Not Found` / `409 Conflict`)
* `DELETE /productos/{id}` — Elimina un producto (`204 No Content` / `404 Not Found` / `409 Conflict`)

### Categorías (`/categorias`)
* `GET /categorias` — Lista todas las categorías disponibles (`200 OK`)

### Pedidos (`/pedidos`)
* `GET /pedidos` — Lista todos los pedidos realizados (`200 OK`)
* `GET /pedidos/{id}` — Obtiene el detalle de un pedido por su ID (`200 OK` / `404 Not Found`)
* `POST /pedidos` — Crea un nuevo pedido y descuenta stock (`201 Created` / `400 Bad Request` / `404 Not Found`)

