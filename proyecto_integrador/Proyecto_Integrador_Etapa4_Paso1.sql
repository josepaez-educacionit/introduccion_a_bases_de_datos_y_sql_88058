Use TECNO_DB;

-------------------------------------------------------------
# Ejercicio 1
-------------------------------------------------------------
/*
1. Se necesita obtener el siguiente reporte:
	- Listado que incluya tanto los artículos como las categorías en el mismo informe.
*/  

	SELECT	ArticuloID AS ID, Nombre, Precio, Stock, 'Articulo' AS Tipo
	FROM	ARTICULOS
		UNION
	SELECT	CategoriaID AS ID, Nombre, NULL AS Precio, NULL AS Stock, 'Categoria' AS Tipo
	FROM	CATEGORIA;


/*
Listado que incluya tanto los clientes como las localidades en el mismo informe.
*/
	SELECT 	ClienteID AS ID, Nombre, Apellido, Direccion, 'Cliente' AS Tipo
	FROM 	CLIENTES
		UNION
	SELECT 	LocalidadID AS ID, Nombre, Provincia AS Apellido, NULL AS Direccion, 'Localidad' AS Tipo
	FROM LOCALIDADES;    
    
-------------------------------------------------------------
/*
3. Se necesita el mismo listado pero incluyendo el nombre de los artículos vendidos.
*/
	SELECT	f.FacturaID, f.Letra, f.Numero, f.Fecha, f.Monto,
			d.ArticuloID, a.Nombre AS NombreArticulo, d.Cantidad
	FROM	FACTURAS f
			JOIN DETALLE d ON  f.FacturaID = d.FacturaID
			JOIN ARTICULOS a ON d.ArticuloID = a.ArticuloID;

-------------------------------------------------------------
/*
4. Se necesitan los datos de las facturas que están a nombre del cliente con apellido "García".
*/
	SELECT	f.FacturaID, f.Letra, f.Numero, f.Fecha, f.Monto,
			c.Nombre, c.Apellido
	FROM	FACTURAS f
				JOIN CLIENTES c ON f.ClienteID = c.ClienteID
	WHERE	c.Apellido = 'García';
    
-------------------------------------------------------------
/*
5. Obtener los artículos que compró el cliente con apellido "López"
*/
SELECT	a.Nombre AS ArticuloNombre,
		c.Nombre AS ClienteNombre,
		c.Apellido AS ClienteApellido
FROM	CLIENTES c
		JOIN FACTURAS f ON c.ClienteID = f.ClienteID
		JOIN DETALLE d ON f.FacturaID = d.FacturaID
		JOIN ARTICULOS a ON d.ArticuloID = a.ArticuloID
WHERE	c.Apellido = 'López';
    