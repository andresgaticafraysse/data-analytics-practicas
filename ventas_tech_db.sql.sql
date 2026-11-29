--Sección 1
--En esta primera sección comprobé que no existían tablas con el mismo nombre. A su vez, cree la base de datos Ventas_Tech_DB y establecí que en esta consulta se usaría tal base de datos. 

DROP TABLE IF EXISTS ventas;
DROP TABLE IF EXISTS productos;
DROP TABLE IF EXISTS clientes;
DROP TABLE IF EXISTS categorias;

CREATE DATABASE Ventas_Tech_DB;

USE Ventas_Tech_DB;

--Sección 2
--Luego, llevé a cabo el DDL (Data Definition Lenguage) para crear la estructura de la base de datos. Para ellos establecí primary keys para cada tabla, y agregué IDENTITY. 

CREATE TABLE categorías(
id_categoria INT IDENTITY PRIMARY KEY,
nombre_categoria VARCHAR(50),
descripcion VARCHAR(200)
); 

CREATE TABLE clientes(
id_cliente INT IDENTITY PRIMARY KEY, 
nombre VARCHAR(100) NOT NULL,
email VARCHAR(100) UNIQUE,
ciudad VARCHAR(50),
fecha_registro DATE NOT NULL
);

CREATE TABLE productos(
id_producto INT IDENTITY PRIMARY KEY,
nombre_producto VARCHAR(100),
id_categoria INT,
precio DECIMAL(10,2) NOT NULL,
stock INT DEFAULT 0,
activo BIT DEFAULT 1,
FOREIGN KEY (id_categoria) REFERENCES categorías(id_categoria)
);

CREATE TABLE ventas(
id_venta INT IDENTITY PRIMARY KEY,
id_cliente INT,
id_producto INT,
cantidad INT NOT NULL,
precio_unitario DECIMAL(10,2) NOT NULL,
fecha_venta DATE NOT NULL,
FOREIGN KEY (id_cliente) REFERENCES clientes(id_cliente),
FOREIGN KEY (id_producto) REFERENCES productos(id_producto)
);

--Sección 3
--En esta tercera sección inserté los datos en las tablas ya creadas con la función INSERT INTO (para elegir la tabla y sus columnas) y VALUES para determinar los valores de cada celda. Añadí IDENTITY en las tablas, por lo que no inserté los valores de "id" de todas las tablas.

INSERT INTO categorías (nombre_categoria, descripcion) VALUES
  ('Computación',    'Laptops, PCs y monitores'),
  ('Accesorios',     'Periféricos y complementos'),
  ('Audio',          'Auriculares y parlantes'),
  ('Almacenamiento', 'Discos y memorias');

  SELECT * FROM categorías;

  INSERT INTO clientes (nombre, email, ciudad, fecha_registro) VALUES
  ('María López',  'maria@mail.com',  'Buenos Aires', '2024-01-05'),
  ('Carlos Ruiz',  'carlos@mail.com', 'Córdoba',      '2024-01-10'),
  ('Ana Gómez',    'ana@mail.com',    'Rosario',      '2024-02-01'),
  ('Pedro Sanz',   'pedro@mail.com',  'Mendoza',      '2024-02-15'),
  ('Laura Torres', 'laura@mail.com',  'Tucumán',      '2024-03-01');

  SELECT * FROM clientes;

  INSERT INTO productos (nombre_producto, id_categoria, precio, stock, activo) VALUES
  ('Laptop Pro 15',      1, 1200.00, 15, 1),
  ('Mouse Inalámbrico',  2,   28.00, 80, 1),
  ('Monitor 4K 27',      1,  450.00, 12, 1),
  ('Auriculares BT Pro', 3,  120.00, 35, 1),
  ('SSD Externo 1TB',    4,  130.00, 18, 1),
  ('Teclado Mecánico',   2,   95.00, 40, 1);

    SELECT * FROM productos;

    INSERT INTO ventas (id_cliente, id_producto, cantidad, precio_unitario, fecha_venta) VALUES
  ( 1, 1, 2, 1200.00, '2024-03-05'),
  ( 2, 2, 5,   28.00, '2024-03-06'),
  ( 3, 3, 1,  450.00, '2024-03-07'),
  ( 1, 4, 2,  120.00, '2024-03-08'),
  ( 4, 5, 3,  130.00, '2024-03-10'),
  ( 2, 6, 4,   95.00, '2024-03-11'),
  ( 5, 1, 1, 1200.00, '2024-03-12'),
  ( 3, 2, 8,   28.00, '2024-03-13'),
  ( 4, 4, 1,  120.00, '2024-03-14'),
  (5, 3, 2,  450.00, '2024-03-15');


-- Sección 4
-- En la última sección corroboré que todas las tablas las columnas y valores apropiados utilizando SELECT * FROM. 

SELECT * FROM categorías;   -- esperado: 4 filas
SELECT * FROM clientes;     -- esperado: 5 filas
SELECT * FROM productos;    -- esperado: 6 filas
SELECT * FROM ventas;       -- esperado: 10 filas


