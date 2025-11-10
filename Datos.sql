use Tienda
GO

INSERT INTO Cliente (IdCliente, Nombre, Ciudad)
VALUES 
(1, 'Carlos', 'Lima'),
(2, 'Andrea', 'Arequipa'),
(3, 'José', 'Cusco');

UPDATE Cliente SET Apellido = 'Rojas' WHERE IdCliente = 1;
UPDATE Cliente SET Apellido = 'García' WHERE IdCliente = 2;
UPDATE Cliente SET Apellido = 'Quispe' WHERE IdCliente = 3;


UPDATE Cliente SET Telefono = '111111' WHERE IdCliente = 1;
UPDATE Cliente SET Telefono = '222222' WHERE IdCliente = 2;
UPDATE Cliente SET Telefono = '333333' WHERE IdCliente = 3;


INSERT INTO Producto (IdProducto, NombreProducto, Precio)
VALUES
(1, 'Laptop HP', 2500.00),
(2, 'Mouse Inalámbrico', 50.00),
(3, 'Teclado Mecánico', 180.00);


INSERT INTO Venta (IdVenta, IdCliente, IdProducto, Cantidad)
VALUES
(1, 1, 1, 1),   -- Carlos compra Laptop
(2, 2, 2, 2),   -- Andrea compra 2 Mouse
(3, 1, 3, 1);   -- Carlos compra Teclado

SELECT 
    V.IdVenta,
    C.Nombre,
    C.Apellido,
    P.NombreProducto AS Producto,
    V.Cantidad,
    P.Precio,
    (V.Cantidad * P.Precio) AS Total
FROM Venta V
INNER JOIN Cliente C ON V.IdCliente = C.IdCliente
INNER JOIN Producto P ON V.IdProducto = P.IdProducto;

SELECT * FROM Cliente;
SELECT * FROM Venta;
SELECT * FROM Producto;

INSERT INTO Cliente (IdCliente, Nombre,Apellido, Ciudad, Telefono)
VALUES 
(4, 'Cielo',   'Miraval','Lima', '444444'),
(5, 'Camila',  'Miraval','Arequipa', '555555'),
(6, 'Catalina','Miraval','Huanuco', '666666'),
(7, 'Samuel',  'Miraval','La Libertad', '7777777'),
(8, 'Patty',   'Borja'  , 'Lima' , '888888'),
(9, 'Henderson','Miraval','Cajamarca', '999999'),
(10,'Juan',    'Ordinola','Chiclayo', '10000000'),
(11,'Pedro' , 'Pajuelo','Arequipa', '11111111'),
(12,'Emiliano','Chavez','Junin' , '122222222');

INSERT INTO Venta (IdVenta, IdCliente, IdProducto, Cantidad)
VALUES
(4, 1, 1, 1),   -- 
(5, 2, 2, 2),   -- 
(6, 3, 3, 1),
(7, 4, 1, 1),   -- 
(8, 5, 2, 2),
(9, 6, 3, 1),
(10, 7, 1, 1),
(11, 8, 2, 2),
(12, 9, 3, 1),
(13, 10, 1, 1),
(14, 11, 2, 2),
(15, 12, 3, 1);

SELECT * FROM Ciudad;
SELECT * FROM Cliente;

INSERT INTO Ciudad (IdCiudad,NombreCiudad)
VALUES
(1,'Lima'),
(2,'Arequipa'),
(3,'Huanuco'),
(4,'La Libertad'),
(5,'Cajamarca'),
(6,'Chiclayo'),
(7,'Junin');
(8,'Cusco');


UPDATE Cliente SET IdCiudad = 1 WHERE Ciudad ='Lima';
UPDATE Cliente SET IdCiudad = 2 WHERE Ciudad ='Arequipa';
UPDATE Cliente SET IdCiudad = 3 WHERE Ciudad ='Huanuco';
UPDATE Cliente SET IdCiudad = 4 WHERE Ciudad ='La Libertad';
UPDATE Cliente SET IdCiudad = 5 WHERE Ciudad ='Cajamarca';
UPDATE Cliente SET IdCiudad = 6 WHERE Ciudad ='Chiclayo';
UPDATE Cliente SET IdCiudad = 7 WHERE Ciudad ='Junin';
UPDATE Cliente SET IdCiudad = 8 WHERE Ciudad ='Cusco';

SELECT Nombre, Apellido , IdCiudad FROM Cliente;

SELECT IdCiudad , NombreCiudad FROM Ciudad;
SELECT * FROM Ciudad  WHERE IdCiudad =2;
SELECT * FROM Cliente WHERE IdCiudad =2;

SELECT * FROM Cliente
ORDER BY Apellido ASC;

SELECT * FROM Cliente WHERE Nombre LIKE 'E%';

SELECT * FROM Cliente
SELECT Nombre + ' ' + Apellido AS Nombre_Completo 
FROM CLiente
WHERE IdCiudad NOT LIKE '1'
ORDER BY  Nombre DESC;

SELECT*FROM Cliente;
SELECT*FROM Venta;
SELECT*FROM Producto;
---------------------1. MOSTRAR LAS VENTAS CON INFORMACION COMPLETA ------------------------------
SELECT
V.IdVenta ,
V.Fecha,
C.Nombre + ' ' + C.Apellido AS Nombre_Cliente,
P.NombreProducto,
V.Cantidad,
P.Precio,
( P.Precio * V.Cantidad ) AS Total
FROM Venta V
INNER JOIN Cliente C ON V.IdCliente = C.IdCliente
INNER JOIN Producto P ON V.IdProducto = P.IdProducto;

---------------------2.VENTAS REALIZADAS POR CLIENTES DE LIMA---------------------------------
SELECT

V.IdVenta,
C.Nombre + '' + Apellido AS Nombre_Cliente,
Ci.NombreCiudad AS Ciudad,
P.NombreProducto,
V.Cantidad,
P.Precio,
(V.Cantidad * P.Precio) AS Total_Venta
FROM Venta V
INNER JOIN Cliente C ON V.IdCliente = C.IdCliente
INNER JOIN Ciudad Ci ON C.idCiudad = Ci.IdCiudad
INNER JOIN  Producto P ON V.IdProducto = P.IdProducto
WHERE Ci.NombreCiudad ='Lima';

-----------------------------3. VENTAS DEL 2025-11-09------------------------
SELECT
V.IdVenta,
V.Fecha,
C.Nombre + '' + Apellido AS Nombre_Cliente,
P.NombreProducto,
V.Cantidad,
P.Precio,
(V.Cantidad * P.Precio) AS Total_Venta
FROM Venta V
INNER JOIN Cliente C ON V.IdCliente = C.IdCliente
INNER JOIN  Producto P ON V.IdProducto = P.IdProducto
WHERE V.Fecha ='2025-11-09';


------------4 .CLIENTES QUE COMPRARON MAS DE UN PRODUCTO EL 2025-11-09----------------------------
SELECT
C.IdCliente,
C.Nombre + ' ' + Apellido AS Nombre_Cliente,
V.Fecha,
SUM (V.Cantidad) AS TotalProductosComprados

FROM Venta V
INNER JOIN Cliente C ON V.IdCliente = C.IdCliente
WHERE V.Fecha ='2025-11-09'
GROUP BY C.IdCliente, C.Nombre, C.Apellido, V.Fecha
HAVING SUM(V.Cantidad) >1;

------------------------5. VENTAS DONDE EL PRODUCTO SEA LAPTOP HP-------------------------------
SELECT
C.Nombre + ' ' + C.Apellido AS Nombre_Cliente,
P.NombreProducto,
Ci.NombreCiudad,
V.Cantidad

FROM Venta V
INNER JOIN Cliente C ON V.IdCliente = C.IdCliente
INNER JOIN Ciudad Ci ON C.IdCiudad = Ci.IdCiudad
INNER JOIN Producto P ON V.IdProducto = P.IdProducto
WHERE P.NombreProducto ='Laptop HP';

---------------------6. MUESTRA EL TOTAL GASTADO EN CADA VENTA ------------------------
SELECT

C.Nombre + ' ' + C.Apellido AS Nombre_CLiente,
P.NombreProducto AS Producto,
V.Cantidad,
(V.Cantidad * P.Precio) AS Total_Gastado

FROM Venta V
INNER JOIN Cliente C ON V.IdCliente = C.IdCliente
INNER JOIN Producto P ON V.IdProducto = P.IdProducto;

-----------------------7. CLIENTES QUE HAYAN COMPRADO PRECIO MAYOR A 100-------------------

SELECT

C.Nombre + ' ' + C.Apellido AS Nombre_Cliente,
P.NombreProducto,
P.Precio

FROM Venta V
INNER JOIN Cliente C ON V.IdCliente = C.IdCliente
INNER JOIN Producto P ON V.IdProducto = P.IdProducto

WHERE (P.Precio )>= 100 ; 

--------------------9. CLIENTES CON APELLIDO MIRAVAL----------------------------------

SELECT

V.IdVenta,
V.Fecha,
C.Nombre + ' ' + C.Apellido AS Nombre_Cliente,
Ci.NombreCiudad

FROM Venta V

INNER JOIN Cliente C ON V.IdCliente = C.IdCliente
INNER JOIN Ciudad Ci ON C.IdCiudad = Ci.IdCiudad

ORDER BY 
Ci.NombreCiudad ASC,
V.fecha DESC;

----------------------------------10.  AREQUIPA O LIMA , NO MOUSE INALMBRICO --------------------

SELECT 
    c.Nombre + ' ' + c.Apellido AS Nombre_Cliente,   
    ci.NombreCiudad,
    V.Cantidad,
    P.NombreProducto

FROM Venta V

INNER JOIN Cliente c ON v.IdCliente = c.IdCliente
INNER JOIN Ciudad ci ON c.IdCiudad = ci.IdCiudad
INNER JOIN Producto p ON V.IdProducto = p.IdProducto
WHERE 
ci.NombreCiudad IN ('Arequipa','Lima') AND
P.NombreProducto <> 'Mouse Inalámbrico';


