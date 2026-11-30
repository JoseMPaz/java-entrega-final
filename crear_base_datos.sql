/*
En terminal ejecutar:
mysql -u root -p
Contraseña: root
Ejecutar:
SOURCE crear_base_datos.sql;
EXIT;
*/

DROP DATABASE IF EXISTS bikes_store;
CREATE DATABASE bikes_store;
USE bikes_store;

CREATE TABLE categoria (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(255) NOT NULL
);

CREATE TABLE producto (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(255) NOT NULL,
    precio DECIMAL(38,2),
    stock INT NOT NULL,
    imagen VARCHAR(500),
    categoria_id INT,
    FOREIGN KEY (categoria_id) REFERENCES categoria(id)
);

-- Precarga obligatoria de categorías para que funcionen los POST de productos
INSERT INTO categoria (id, nombre) VALUES
(1, 'Bicicletas'),
(2, 'Repuestos'),
(3, 'Accesorios');

