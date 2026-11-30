# =====================================================================
# PRUEBAS CON CURL - ADAPTADO A BASE DE DATOS bikes_store
# Categorías existentes: 1 (Bicicletas), 2 (Repuestos), 3 (Accesorios)
# Ejecutar: bash pruebas_curl.sh  (o copiar y pegar bloque por bloque)
# =====================================================================


# ---------------------------------------------------------------------
# 0. GET categorías -> 200 OK
# ---------------------------------------------------------------------
curl -i http://localhost:8080/categorias


# ---------------------------------------------------------------------
# 1. GET productos -> 200 OK
# ---------------------------------------------------------------------
curl -i http://localhost:8080/productos


# ---------------------------------------------------------------------
# 2A. POST crear producto 1 (Bicicleta) -> 201 Created
# ---------------------------------------------------------------------
curl -i -X POST http://localhost:8080/productos \
  -H "Content-Type: application/json" \
  -d '{"nombre": "Bicicleta Mountain Bike", "precio": 350000, "stock": 10, "imagen": "https://i.ibb.co/B27Nqh8b/bici.jpg", "categoria": {"id": 1}}'
  
# ---------------------------------------------------------------------
# 2B. POST crear producto 2 (Casco) -> 201 Created
# (Necesario para probar pedidos con 2 productos distintos)
# ---------------------------------------------------------------------
curl -i -X POST http://localhost:8080/productos \
  -H "Content-Type: application/json" \
  -d '{"nombre": "Casco Urbano", "precio": 45000, "stock": 15, "imagen": "https://i.ibb.co/m5pSjMGt/casco.png", "categoria": {"id": 3}}'
  

# ---------------------------------------------------------------------
# 2C. POST crear producto 3 (Para borrar después) -> 201 Created
# ---------------------------------------------------------------------
curl -i -X POST http://localhost:8080/productos \
  -H "Content-Type: application/json" \
  -d '{"nombre": "Cadena Shimano", "precio": 25000, "stock": 20, "imagen": "https://i.ibb.co/vv302LFB/cadena.jpg", "categoria": {"id": 2}}'


# ---------------------------------------------------------------------
# 3. GET por id -> 200 OK
# ---------------------------------------------------------------------
curl -i http://localhost:8080/productos/1


# ---------------------------------------------------------------------
# 4. PUT actualizar producto 1 -> 200 OK
# ---------------------------------------------------------------------
curl -i -X PUT http://localhost:8080/productos/1 \
  -H "Content-Type: application/json" \
  -d '{"nombre": "Bicicleta Mountain Bike Pro", "precio": 380000, "stock": 8, "imagen": "https://i.ibb.co/fzc5M9Ws/bicipro.png", "categoria": {"id": 1}}'


# ---------------------------------------------------------------------
# 5. DELETE eliminar producto 3 (que no tiene pedidos) -> 204 No Content
# ---------------------------------------------------------------------
curl -i -X DELETE http://localhost:8080/productos/3

# ---------------------------------------------------------------------
# 6. POST crear producto 4 (Caliper) -> 201 Created
# ---------------------------------------------------------------------
curl -i -X POST http://localhost:8080/productos \
  -H "Content-Type: application/json" \
  -d '{"nombre": "Caliper", "precio": 30000, "stock": 6, "imagen": "https://i.ibb.co/xSbjNw1p/caliper.jpg", "categoria": {"id": 2}}'



# =====================================================================
# CONSULTAS Y FILTROS DE PRODUCTOS
# =====================================================================

# 18. GET buscar por nombre -> 200 OK
curl -i "http://localhost:8080/productos?nombre=bicicleta"

# 19. GET buscar por nombre en mayúsculas -> 200 OK
curl -i "http://localhost:8080/productos?nombre=BICICLETA"

# 23. GET por categoría existente -> 200 OK
curl -i "http://localhost:8080/productos/categoria/Bicicletas"

# 24. GET por una categoría sin productos -> 200 OK con []
curl -i "http://localhost:8080/productos/categoria/Zapatos"

# 28. GET valor del inventario -> 200 OK
curl -i http://localhost:8080/productos/valor-inventario

# 29. GET productos con el nombre de su categoría -> 200 OK
curl -i http://localhost:8080/productos/con-categoria


# =====================================================================
# PEDIDOS Y VALIDACIONES
# =====================================================================

# Pedidos: crear pedido -> 201 Created (usa producto 1 y producto 2)
curl -i -X POST http://localhost:8080/pedidos \
  -H "Content-Type: application/json" \
  -d '{"items": [{"productoId": 1, "cantidad": 2}, {"productoId": 2, "cantidad": 1}]}'

# Pedidos: listar -> 200 OK
curl -i http://localhost:8080/pedidos

# Pedidos: obtener por id -> 200 OK
curl -i http://localhost:8080/pedidos/1

# Pedidos: id inexistente -> 404
curl -i http://localhost:8080/pedidos/999

# Pedidos: stock insuficiente -> 400
curl -i -X POST http://localhost:8080/pedidos \
  -H "Content-Type: application/json" \
  -d '{"items": [{"productoId": 1, "cantidad": 1}, {"productoId": 2, "cantidad": 9999}]}'

# Pedidos: producto inexistente -> 404
curl -i -X POST http://localhost:8080/pedidos \
  -H "Content-Type: application/json" \
  -d '{"items": [{"productoId": 999, "cantidad": 1}]}'

# Pedidos: sin productos -> 400
curl -i -X POST http://localhost:8080/pedidos \
  -H "Content-Type: application/json" \
  -d '{"items": []}'

# Productos: eliminar un producto que figura en pedidos (producto 1) -> 409 Conflict
curl -i -X DELETE http://localhost:8080/productos/1
