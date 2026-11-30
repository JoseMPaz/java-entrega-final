# java-entrega-final

API REST desarrollada con **Java** y **Spring Boot** para la gestión de productos, categorías y pedidos *(Proyecto Final — Talento Tech)*.

---

## 📋 Requisitos previos
* **Java 17** o superior
* **MySQL Server** ejecutándose en el puerto `3306`
* **Python 3** *(opcional, requerido para levantar el servidor local del frontend)*

---

## 0: Ejecución del proyecto completo
Ver informe.pdf

## 🗄️ 1. Configuración de la Base de Datos
Asegurate de que el servicio de MySQL esté activo. Luego, abrí una terminal en la carpeta raíz del proyecto y ejecutá el script de creación:

```bash
chmod +x crear_bd.sh
./crear_bd.sh
```
> **Nota:** El script utiliza el usuario `root` y contraseña `root` por defecto. Si tu configuración local es distinta, editá las credenciales dentro de `crear_bd.sh`.

---

## ⚙️ 2. Ejecución del Backend
Desde una terminal ubicada en la raíz del proyecto, iniciá la aplicación Spring Boot:

```bash
chmod +x iniciar_backend.sh
./iniciar_backend.sh
```
*(En Windows, ejecutá: `mvnw.cmd spring-boot:run`)*

La API quedará disponible en: `http://localhost:8080`

---

## 🧪 3. Pruebas automatizadas
Con el backend en ejecución, abrí una segunda terminal en la raíz del proyecto y corré la batería de pruebas:

```bash
chmod +x pruebas_curl.sh
./pruebas_curl.sh > resultado_pruebas_curl.txt
```
Los resultados detallados de cada petición se guardarán en el archivo `resultado_pruebas_curl.txt`.

---

## 🖥️ 4. Ejecución del Frontend
Para evitar bloqueos de **CORS** al consumir la API desde el navegador, levantá el cliente web mediante un servidor local en el puerto `5500`:

```bash
chmod +x iniciar_frontend.sh
./iniciar_frontend.sh
```
Una vez iniciado, ingresá desde tu navegador a: `http://localhost:5500`

---

## 🔗 5. Documentación de Endpoints

### 📦 Productos (`/productos`)

| Método | Endpoint | Descripción | Códigos de respuesta |
| :--- | :--- | :--- | :--- |
| `GET` | `/productos` | Lista todos los productos | `200 OK` |
| `GET` | `/productos/{id}` | Obtiene un producto por su ID | `200 OK` / `404 Not Found` |
| `GET` | `/productos?nombre={texto}` | Busca productos por coincidencia en el nombre | `200 OK` |
| `GET` | `/productos/categoria/{categoria}` | Filtra productos por nombre de categoría | `200 OK` |
| `GET` | `/productos/con-categoria` | Lista productos junto con el nombre de su categoría | `200 OK` |
| `GET` | `/productos/valor-inventario` | Calcula el valor monetario total del inventario | `200 OK` |
| `POST` | `/productos` | Crea un nuevo producto | `201 Created` / `400 Bad Request` / `409 Conflict` |
| `PUT` | `/productos/{id}` | Actualiza un producto existente | `200 OK` / `400 Bad Request` / `404 Not Found` / `409 Conflict` |
| `DELETE` | `/productos/{id}` | Elimina un producto | `204 No Content` / `404 Not Found` / `409 Conflict` |

### 🏷️ Categorías (`/categorias`)

| Método | Endpoint | Descripción | Códigos de respuesta |
| :--- | :--- | :--- | :--- |
| `GET` | `/categorias` | Lista todas las categorías disponibles | `200 OK` |

### 🛒 Pedidos (`/pedidos`)

| Método | Endpoint | Descripción | Códigos de respuesta |
| :--- | :--- | :--- | :--- |
| `GET` | `/pedidos` | Lista todos los pedidos realizados | `200 OK` |
| `GET` | `/pedidos/{id}` | Obtiene el detalle de un pedido por su ID | `200 OK` / `404 Not Found` |
| `POST` | `/pedidos` | Crea un nuevo pedido y descuenta el stock | `201 Created` / `400 Bad Request` / `404 Not Found` |

