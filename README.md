# java-entrega-final
API REST desarrollada con Java y Spring Boot para la gestión de productos, categorías y pedidos (Proyecto Final - Talento Tech).

## Requisitos previos
* Java 17 o superior
* MySQL Server ejecutándose en el puerto `3306`

## Configuración de la Base de Datos
1. Ingresar a MySQL:
   ```bash
   mysql -u root -p
   # Contraseña: root
   ```
2. Crear la base de datos:
   ```sql
   CREATE DATABASE bikes_store;
   EXIT;
   ```
   *(Nota: las tablas se generan automáticamente al iniciar el servidor por primera vez. Luego de iniciar la aplicación, insertar las categorías iniciales)*:
   ```sql
   USE bikes_store;
   INSERT INTO categoria (nombre) VALUES ('Bicicletas'), ('Repuestos'), ('Accesorios');
   ```

## Cómo ejecutar el proyecto
En una terminal dentro de la carpeta raíz del proyecto:
```bash
chmod +x run.sh
./run.sh
```
*(En Windows puede ejecutarse con `mvnw.cmd spring-boot:run`)*.

El servidor quedará disponible en `http://localhost:8080`. Para usar la interfaz web, abrir el archivo `front/index.html` en el navegador.

## Pruebas automatizadas
Con el servidor levantado, ejecutar en otra terminal:
```bash
chmod +x pruebas_curl.sh
./pruebas_curl.sh
```

## Lista de Endpoints

### Productos (`/productos`)
* `GET /productos` — Lista todos los productos (`200 OK`)
* `GET /productos/{id}` — Obtiene un producto por su ID (`200 OK` / `404 Not Found`)
* `GET /productos?nombre={texto}` — Busca productos por coincidencia de nombre (`200 OK`)
* `GET /productos/categoria/{categoria}` — Filtra productos por nombre de categoría (`200 OK`)
* `GET /productos/con-categoria` — Lista productos junto con el nombre de su categoría (`200 OK`)
* `GET /productos/valor-inventario` — Calcula el valor total del inventario (`200 OK`)
* `POST /productos` — Crea un nuevo producto (`201 Created` / `400 Bad Request` / `409 Conflict`)
* `PUT /productos/{id}` — Actualiza un producto existente (`200 OK` / `400 Bad Request` / `404 Not Found` / `409 Conflict`)
* `DELETE /productos/{id}` — Elimina un producto (`204 No Content` / `404 Not Found` / `409 Conflict`)

### Categorías (`/categorias`)
* `GET /categorias` — Lista todas las categorías disponibles (`200 OK`)

### Pedidos (`/pedidos`)
* `GET /pedidos` — Lista todos los pedidos realizados (`200 OK`)
* `GET /pedidos/{id}` — Obtiene el detalle de un pedido por ID (`200 OK` / `404 Not Found`)
* `POST /pedidos` — Crea un nuevo pedido y descuenta stock (`201 Created` / `400 Bad Request` / `404 Not Found`)

