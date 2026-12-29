/*
create database Libreria
go
use Libreria
go
create table Autores(
	ID tinyint primary key not null identity (1, 1),
	Nombre varchar(50) not null,
	Apellido varchar(50) not null,
	Pais varchar(50)
)
create table Libros(
	ID tinyint primary key not null identity (1, 1),
	FechaPublicacion date not null,
	Titulo varchar(50) not null,
	IDAutor tinyint foreign key references Autores(ID)
)
create table Clientes(
	ID tinyint primary key not null identity (1, 1),
	Nombre varchar(50) not null,
	Apellido varchar(50) not null,
	Mail varchar(50) unique
)
create table Ventas(
	ID tinyint primary key not null identity (1, 1),
	IDCliente tinyint not null foreign key references Clientes(ID),
	IDLibro tinyint not null foreign key references Libros(ID),
	Fecha date not null check (Fecha <= getdate()),
	Puntaje tinyint null,
	Importe money not null check (Importe > 0)
)
----------------------------------------------------------------------------

INSERT INTO Autores (Nombre, Apellido, Pais) VALUES
('Gabriel', 'García Márquez', 'Colombia'),
('Julio', 'Cortázar', 'Argentina'),
('Jorge Luis', 'Borges', 'Argentina'),
('Isabel', 'Allende', 'Chile'),
('Mario', 'Vargas Llosa', 'Perú'),
('Ernest', 'Hemingway', 'Estados Unidos'),
('George', 'Orwell', 'Reino Unido'),
('Jane', 'Austen', 'Reino Unido'),
('Stephen', 'King', 'Estados Unidos'),
('J. K.', 'Rowling', 'Reino Unido'),
('Haruki', 'Murakami', 'Japón'),
('Paulo', 'Coelho', 'Brasil'),
('Miguel', 'de Cervantes', 'España'),
('Fiódor', 'Dostoyevski', 'Rusia'),
('Agatha', 'Christie', 'Reino Unido');
GO

INSERT INTO Clientes (Nombre, Apellido, Mail) VALUES
('Juan', 'Pérez', 'juan.perez@gmail.com'),
('María', 'Gómez', 'maria.gomez@gmail.com'),
('Lucas', 'Fernández', 'lucas.fernandez@gmail.com'),
('Sofía', 'Martínez', 'sofia.martinez@gmail.com'),
('Nicolás', 'Rodríguez', 'nicolas.rodriguez@gmail.com'),
('Camila', 'López', 'camila.lopez@gmail.com'),
('Mateo', 'Sánchez', 'mateo.sanchez@gmail.com'),
('Valentina', 'Romero', 'valentina.romero@gmail.com'),
('Santiago', 'Torres', 'santiago.torres@gmail.com'),
('Lucía', 'Díaz', 'lucia.diaz@gmail.com'),
('Tomás', 'Álvarez', 'tomas.alvarez@gmail.com'),
('Martina', 'Ruiz', 'martina.ruiz@gmail.com'),
('Agustín', 'Moreno', 'agustin.moreno@gmail.com'),
('Carolina', 'Castro', 'carolina.castro@gmail.com'),
('Federico', 'Ortiz', 'federico.ortiz@gmail.com');
GO

INSERT INTO Libros (FechaPublicacion, Titulo, IDAutor) VALUES
('1951-06-01', 'El coronel no tiene quien le escriba', 1),
('1968-01-01', 'El libro de Manuel', 2),
('1949-01-01', 'El Aleph', 3),
('1985-01-01', 'De amor y de sombra', 4),
('1981-01-01', 'La guerra del fin del mundo', 5),
('1929-05-01', 'Adiós a las armas', 6),
('1949-06-08', '1984', 7),
('1815-12-01', 'Emma', 8),
('1977-11-01', 'El resplandor', 9),
('1998-07-02', 'Harry Potter y la cámara secreta', 10),
('2005-05-10', 'After Dark', 11),
('1994-01-01', 'Veronika decide morir', 12),
('1615-11-01', 'Don Quijote de la Mancha II', 13),
('1867-01-01', 'El jugador', 14),
('1937-01-01', 'Muerte en el Nilo', 15),
('1961-01-01', 'El otoño del patriarca', 1),
('1956-01-01', 'Final del juego', 2),
('1970-01-01', 'El informe de Brodie', 3),
('1991-01-01', 'El plan infinito', 4),
('1977-01-01', 'Pantaleón y las visitadoras', 5),
('1950-09-01', 'Al otro lado del río y entre los árboles', 6),
('1933-01-01', 'La hija del reverendo', 7),
('1818-01-01', 'La abadía de Northanger', 8),
('1987-01-01', 'Misery', 9),
('1999-07-08', 'Harry Potter y el prisionero de Azkaban', 10),
('2009-05-28', '1Q84', 11),
('2003-01-01', 'Once minutos', 12),
('1613-01-01', 'Novelas ejemplares', 13),
('1864-01-01', 'Memorias del subsuelo', 14),
('1939-01-01', 'Diez negritos', 15);
GO

INSERT INTO Ventas (IDCliente, IDLibro, Fecha, Puntaje, Importe) VALUES
(1, 1, '2025-09-15', 5, 18500),
(2, 2, '2025-09-20', 4, 17500),
(3, 3, '2025-09-25', 5, 20000),
(4, 4, '2025-10-02', 4, 21500),
(5, 5, '2025-10-10', 3, 19500),
(6, 6, '2025-10-18', 5, 18000),
(7, 7, '2025-10-25', 4, 16500),
(8, 8, '2025-11-03', 5, 15500),
(9, 9, '2025-11-12', 4, 24000),
(10, 10, '2025-11-20', 5, 22000),
(11, 11, '2025-12-01', 4, 25000),
(12, 12, '2025-12-10', 3, 14500),
(13, 13, '2025-12-18', 5, 27000),
(14, 14, '2025-12-22', 4, 18500),
(15, 15, '2025-12-28', NULL, 23000),
(1, 16, '2026-01-05', 5, 19000),
(2, 17, '2026-01-12', 4, 17500),
(3, 18, '2026-01-20', 5, 21000),
(4, 19, '2026-01-28', 4, 16000),
(5, 20, '2026-02-05', 3, 20000),
(6, 21, '2026-02-14', 5, 18500),
(7, 22, '2026-02-20', 4, 17000),
(8, 23, '2026-03-01', 5, 16000),
(9, 24, '2026-03-10', 4, 24500),
(10, 25, '2026-03-18', 5, 22500),
(11, 26, '2026-04-02', 4, 25500),
(12, 27, '2026-04-15', 3, 15000),
(13, 28, '2026-05-01', 5, 28000),
(14, 29, '2026-05-18', 4, 19500),
(15, 30, '2026-06-01', 5, 23500);
GO
*/

/*1-los títulos y las fechas de publicación de los libros publicados a partir del 1 de enero de 2000, 
ordenados del más antiguo al más reciente*/
Select Titulo, FechaPublicacion from Libros
Where FechaPublicacion >= '01/01/2000'
ORDER BY FechaPublicacion ASC

/*2-nombres, apellidos y correos electrónicos de los clientes cuyo apellido comienza con la letra «M», ordenados alfabeticanmente por apellido */
Select Nombre, Apellido, Mail from Clientes
WHERE Apellido LIKE 'M%'
ORDER BY Apellido ASC

/*3-Títulos y fechas de publicación de los libros publicados entre el 1 de enero de 1990 y el 31 de diciembre de 2010 (inclusive), 
ordenados del más reciente al más antiguo.*/
SET DATEFORMAT DMY
Select Titulo, FechaPublicacion from Libros
WHERE FechaPublicacion >= '01/01/1990' AND FechaPublicacion <= '31/12/2010'
ORDER BY FechaPublicacion DESC

/*4-Nombre y apellido de los autores cuyo país sea Argentina o España, ordenados alfabéticamente por apellido. */
Select Nombre, Apellido from Autores
WHERE Pais = 'Argentina' or Pais = 'España'
ORDER BY Apellido ASC

/*5-Títulos de los libros publicados antes del año 2000, junto con el nombre y apellido de sus autores, ordenados alfabéticamente por título. */
Select Libros.Titulo, Autores.Nombre, Autores.Apellido from Libros
INNER JOIN Autores
ON libros.IDAutor = Autores.ID
WHERE YEAR(FechaPublicacion) < 2000
ORDER BY Titulo ASC

/*6-Nombre y apellido de los clientes que realizaron compras por un importe superior a $5.000, junto con el importe y 
la fecha de cada venta, ordenados de mayor a menor importe. */
Select Clientes.Nombre, Clientes.Apellido, Ventas.Importe, Ventas.Fecha FROM Clientes
INNER JOIN Ventas
ON Ventas.IDCliente = Clientes.ID
WHERE Importe > 5000
ORDER BY IMPORTE DESC

/*7-Nombre y apellido de los clientes que realizaron compras durante el año 2024, junto con el título del libro 
comprado y la fecha de venta, ordenados cronológicamente desde la compra más reciente hasta la más antigua*/
Select Clientes.Nombre, Clientes.Apellido, Libros.Titulo, Ventas.Fecha From Clientes
INNER JOIN Ventas
ON Ventas.IDCliente = Clientes.ID
INNER JOIN Libros
ON Ventas.IDLibro = Libros.ID
WHERE YEAR(Fecha) = 2024
ORDER BY Fecha DESC
/*8-Nombre y apellido de cada cliente, junto con la cantidad total de compras que realizó, incluyendo únicamente 
a los clientes que hayan realizado al menos una compra, ordenados de mayor a menor cantidad de compras.*/
Select Clientes.Apellido, Clientes.Nombre, COUNT(Ventas.ID) AS CantidadCompras from Clientes
INNER JOIN Ventas
ON Clientes.ID = Ventas.IDCliente
GROUP BY Clientes.Apellido, Clientes.Nombre
ORDER BY COUNT(Ventas.ID) DESC

/*9-Nombre y apellido de los clientes que realizaron más de 3 compras, junto con la cantidad total de 
compras de cada uno, ordenados de mayor a menor cantidad. */
Select Nombre, Apellido, COUNT(Ventas.ID) AS CantidadCompras from Clientes
INNER JOIN Ventas
ON Clientes.ID = Ventas.IDCliente
GROUP BY Nombre, Apellido, Clientes.ID
HAVING COUNT(Ventas.ID) > 3
ORDER BY CantidadCompras DESC

/*10-Nombre y apellido de cada cliente, junto con el importe total gastado en compras, incluyendo 
únicamente a los clientes que gastaron más de $20.000 en total, ordenados de mayor a menor importe gastado. */
Select Clientes.Nombre, Clientes.Apellido, SUM(Ventas.Importe) AS ImporteTotal from Clientes
INNER JOIN Ventas
ON Clientes.ID = Ventas.IDCliente
GROUP BY Clientes.Nombre, Clientes.Apellido, Clientes.ID
HAVING SUM(Ventas.Importe) > 20000
ORDER BY ImporteTotal DESC

/*11-Título de cada libro y cantidad total de veces que fue vendido, incluyendo también los libros 
que nunca se vendieron, ordenados de mayor a menor cantidad de ventas. */
Select Libros.Titulo, COUNT(Ventas.IDLibro) as CantidadVendida from Libros
LEFT JOIN Ventas
ON Libros.ID = Ventas.IDLibro
GROUP BY Libros.Titulo, Libros.ID
ORDER BY CantidadVendida DESC

/*12-Nombre y apellido de los autores, junto con la cantidad de libros que tiene cada uno en la 
librería, incluyendo también los autores que no tienen libros registrados, ordenados de mayor a 
menor cantidad de libros. */
Select Nombre, Apellido, COUNT(Libros.ID) AS CantidadLibros from Autores
LEFT JOIN Libros
ON Autores.ID = Libros.IDAutor
GROUP BY Autores.Nombre, Autores.Apellido, Autores.ID
ORDER BY CantidadLibros DESC

/*13-Nombre y apellido de cada cliente, junto con la fecha de su última compra, incluyendo 
únicamente a quienes realizaron al menos una compra, ordenados desde la compra más reciente 
hasta la más antigua. */
Select Clientes.Nombre, Clientes.Apellido, MAX(Ventas.Fecha) AS UltimaCompra from Clientes
INNER JOIN Ventas
ON Clientes.ID = Ventas.IDCliente
GROUP BY Clientes.Nombre, Clientes.Apellido, Clientes.ID
ORDER BY UltimaCompra DESC

/*14-Título de cada libro, nombre y apellido de su autor e importe total recaudado por sus 
ventas, incluyendo también los libros que nunca se vendieron, ordenados de mayor a menor recaudación. */
Select Libros.Titulo, Autores.Nombre, Autores.Apellido, ISNULL(SUM(Ventas.Importe),0) AS ImporteTotal from Libros
LEFT JOIN Autores
ON Libros.IDAutor = Autores.ID
LEFT JOIN Ventas
ON Libros.ID = Ventas.IDLibro
GROUP BY Libros.Titulo, Autores.Nombre, Autores.Apellido, Libros.ID
ORDER BY ImporteTotal DESC

/*15-Nombre y apellido de los clientes que realizaron compras por un importe superior al promedio de 
todas las ventas, mostrando el importe y la fecha de cada compra que cumple esa condición, ordenadas de 
mayor a menor importe. */
Select Nombre, apellido, importe, Fecha from Clientes
INNER JOIN Ventas
ON Clientes.ID = Ventas.IDCliente
WHERE Importe > (Select AVG(Importe) from Ventas)
ORDER BY Importe DESC

/*16-Nombre, apellido y mail de los clientes que nunca realizaron una compra, utilizando 
una subconsulta y sin utilizar JOIN, ordenados alfabéticamente por apellido. */
Select Nombre, Apellido, mail from Clientes
WHERE Clientes.ID not in (Select Ventas.IDCliente from Ventas)
ORDER BY Apellido ASC

/*17-Título de los libros cuyo puntaje promedio sea superior al puntaje promedio general 
de todas las ventas, mostrando también el puntaje promedio de cada libro, ordenados de 
mayor a menor puntaje. */
Select Libros.Titulo,AVG(Ventas.Puntaje) as Promedio from Libros
INNER JOIN Ventas
ON Libros.ID = Ventas.IDLibro
GROUP BY Libros.ID,Libros.Titulo
HAVING AVG(Ventas.Puntaje) > (Select AVG(Puntaje) FROM Ventas)
ORDER BY Promedio DESC

/* */
/* */
/* */
/* */