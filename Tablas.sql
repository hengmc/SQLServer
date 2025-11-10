-- CREACION DE BASE DE DATOS --

CREATE DATABASE Clientes

ALTER  DATABASE Clientes
modify name = Tienda
use Tienda
GO

CREATE TABLE Cliente ( IdCliente INT primary key, Nombre VARCHAR(50), Apellido VARCHAR(50), Ciudad VARCHAR(50), Telefono INT);

select * FROM Cliente

CREATE TABLE Producto ( 
    Idproducto INT primary key, 
    NombreProducto  VARCHAR(100) NOT NULL, 
    Precio DECIMAL (10,2) NOT NULL);

CREATE TABLE Venta (
    IdVenta INT primary key,
    Fecha DATE DEFAULT GETDATE(),
    IdCliente INT,
    IdProducto INT,
    Cantidad INT DEFAULT 1,
    FOREIGN KEY (IdCliente) REFERENCES Cliente(IdCliente),
    FOREIGN KEY (IdProducto) REFERENCES Producto(IdProducto)
);

CREATE TABLE Ciudad 
(IdCiudad INT primary key,
 NombreCiudad VARCHAR(50));

 ALTER TABLE Cliente
 ADD IdCiudad INT;

ALTER TABLE Cliente
ADD CONSTRAINT FK_Cliente_Ciudad
FOREIGN KEY (IdCiudad) REFERENCES Ciudad(IdCiudad);

ALTER TABLE Cliente
DROP COLUMN Ciudad;

ALTER TABLE Cliente
ADD DNI CHAR(8) NOT NULL DEFAULT '00000000';

UPDATE Cliente SET DNI = '12345678' WHERE IdCliente = 1;
UPDATE Cliente SET DNI = '87654321' WHERE IdCliente = 2;
UPDATE Cliente SET DNI = '44556677' WHERE IdCliente = 3;
UPDATE Cliente SET DNI = '44556678' WHERE IdCliente = 4;
UPDATE Cliente SET DNI = '55667788' WHERE IdCliente = 5;
UPDATE Cliente SET DNI = '66778899' WHERE IdCliente = 6;
UPDATE Cliente SET DNI = '77889910' WHERE IdCliente = 7;
UPDATE Cliente SET DNI = '88991011' WHERE IdCliente = 8;
UPDATE Cliente SET DNI = '99101112' WHERE IdCliente = 9;
UPDATE Cliente SET DNI = '10111213' WHERE IdCliente = 10;
UPDATE Cliente SET DNI = '11121314' WHERE IdCliente = 11;
UPDATE Cliente SET DNI = '12131415' WHERE IdCliente = 12;


SELECT 
    C.IdCliente,
    C.Nombre,
    C.Apellido,
    C.DNI,
    Ci.NombreCiudad AS Ciudad
FROM Cliente C
INNER JOIN Ciudad Ci ON C.IdCiudad = Ci.IdCiudad;
