--M4

USE Ventas_Tech_DB;

SELECT * FROM ventas;
-- Solo estoy comprobando el acceso a las tablas y que esta esté dentro de la base da datos seleccionada. 


--Consulta 1

SELECT 
	MONTH(fecha_venta) AS mes,
	SUM(cantidad * precio_unitario) AS total_facturado,
	COUNT(id_venta) AS cantidad_pedidos,
	AVG(cantidad * precio_unitario) AS ticket_promedio 
	FROM ventas
	GROUP BY MONTH(fecha_venta)
	;


--Consulta 2

SELECT TOP 5 id_producto, 
	SUM(cantidad) AS unidades_vendidas,
	SUM(cantidad * precio_unitario) AS total_facturado
	FROM ventas
	GROUP BY id_producto
	ORDER BY total_facturado DESC
	;

--Consulta 3

SELECT
	id_cliente,
	COUNT(*) AS cantidad_ventas,
	SUM(cantidad * precio_unitario) AS total_gastado
	FROM ventas
	GROUP BY id_cliente
	HAVING COUNT (*) > 1 
;

--Consulta 4


WITH ventas_por_producto AS (
	SELECT
		id_producto,
		SUM(precio_unitario * cantidad) AS total_facturado
	FROM ventas
	GROUP BY id_producto 
)
SELECT
	id_producto,
	total_facturado,
	CASE
		WHEN total_facturado > (SELECT AVG(total_facturado) FROM ventas_por_producto) THEN 'Por encima'
		ELSE 'Por debajo'
	END AS comparacion_productos
FROM ventas_por_producto
ORDER BY id_producto 
;

--HALLAZGOS
--1: El producto con id_producto = 1 concentra una amplia mayoría de las ventas. La suma del resto de los productos no alcanza el valor del total del prodcuto mencionado. Haciendo que el promedio del total_facturado sea elevado. Esto a pesar de ser un producto con pocas unidades vendidas (3). 

--2: A pesar de que los distintos clientes tengan una igual cantidad de compras, la diferencia en el valor de los productos refleja una amplia diferencia en el total_gastado. Dando como resultado que algunos gasten más de 2000, y otros cerca de los 500. Registrando una diferencia en los montos efectuados de más de 1500. En este sentido, se recomendaría no privilegiar el seguimiento de clientes a partir de la cantidad de ventas sin antes observar el total gastado. 

--3: El producto con id_producto = 5 es el de mayor cantidad de ventas en el mes registrado. Lo cuál no implica que sea el que mayores ingresos regista. Por lo contrario, a pesar de haber sido vendido numerosas veces (13, y el 50% de la cantidad de ventas), es también el que menos facturó. 

