-- Creación de Base de Datos para el Sistema de Ventas 2025

USE master
GO

IF EXISTS (SELECT name FROM sys.databases WHERE name = 'BDVENTAS2025')
    DROP DATABASE BDVENTAS2025
GO

CREATE DATABASE BDVENTAS2025
GO

USE BDVENTAS2025
GO

-- Tabla Clientes
CREATE TABLE Clientes (
    cod_cli char(5) PRIMARY KEY,
    nom_cli varchar(60) NOT NULL,
    dir_cli varchar(80),
    tel_cli varchar(15)
)
GO

-- Tabla Vendedor
CREATE TABLE Vendedor (
    cod_ven char(5) PRIMARY KEY,
    nom_ven varchar(60) NOT NULL,
    tel_ven varchar(15)
)
GO

-- Tabla Ventas_Cab
CREATE TABLE Ventas_Cab (
    num_vta char(8) PRIMARY KEY,
    fec_vta date NOT NULL,
    cod_cli char(5) REFERENCES Clientes,
    cod_ven char(5) REFERENCES Vendedor,
    tot_vta decimal(10,2)
)
GO

-- Tabla Categorias
CREATE TABLE Categorias (
    cod_cat int PRIMARY KEY IDENTITY(1,1),
    nom_cat varchar(50) NOT NULL
)
GO

-- Tabla Articulos
CREATE TABLE Articulos (
    cod_art char(5) PRIMARY KEY,
    nom_art varchar(50) NOT NULL,
    uni_med varchar(25) NOT NULL,
    pre_art decimal(7,2),
    stk_art int,
    cod_cat int REFERENCES Categorias
)
GO

-- Inserción de registros iniciales para pruebas

-- Clientes
INSERT INTO Clientes VALUES ('C0001', 'Maria Lopez Torres', 'Av. Arequipa 1520, Lima', '987654321')
INSERT INTO Clientes VALUES ('C0002', 'Juan Perez Garcia', 'Jr. Union 345, Lima', '912345678')
INSERT INTO Clientes VALUES ('C0003', 'Ana Castillo Rojas', 'Calle Los Pinos 210, Surco', '965432178')
INSERT INTO Clientes VALUES ('C0004', 'Pedro Ramirez Silva', 'Av. Brasil 890, Pueblo Libre', '978123456')
INSERT INTO Clientes VALUES ('C0005', 'Carmen Diaz Flores', 'Jr. Cusco 456, Cercado', '943216789')
GO

-- Vendedor
INSERT INTO Vendedor VALUES ('V0001', 'Roberto Soto Mejia', '956781234')
INSERT INTO Vendedor VALUES ('V0002', 'Lucia Herrera Campos', '941258763')
INSERT INTO Vendedor VALUES ('V0003', 'Miguel Vargas Rios', '978314256')
GO

-- Ventas_Cab - Año 2024
INSERT INTO Ventas_Cab VALUES ('VT000001', '2024-02-10', 'C0001', 'V0001', 1250.50)
INSERT INTO Ventas_Cab VALUES ('VT000002', '2024-03-15', 'C0002', 'V0002', 890.00)
INSERT INTO Ventas_Cab VALUES ('VT000003', '2024-05-20', 'C0003', 'V0001', 2340.75)
INSERT INTO Ventas_Cab VALUES ('VT000004', '2024-06-08', 'C0004', 'V0003', 560.30)
INSERT INTO Ventas_Cab VALUES ('VT000005', '2024-07-22', 'C0001', 'V0002', 1780.00)
INSERT INTO Ventas_Cab VALUES ('VT000006', '2024-08-14', 'C0005', 'V0001', 430.90)
INSERT INTO Ventas_Cab VALUES ('VT000007', '2024-09-30', 'C0002', 'V0003', 3200.00)
INSERT INTO Ventas_Cab VALUES ('VT000008', '2024-10-05', 'C0003', 'V0002', 670.25)
INSERT INTO Ventas_Cab VALUES ('VT000009', '2024-11-18', 'C0004', 'V0001', 1590.40)
INSERT INTO Ventas_Cab VALUES ('VT000010', '2024-12-22', 'C0005', 'V0003', 920.60)

-- Ventas_Cab - Año 2025
INSERT INTO Ventas_Cab VALUES ('VT000011', '2025-01-12', 'C0001', 'V0002', 2100.00)
INSERT INTO Ventas_Cab VALUES ('VT000012', '2025-02-28', 'C0002', 'V0001', 1450.75)
INSERT INTO Ventas_Cab VALUES ('VT000013', '2025-03-15', 'C0003', 'V0003', 780.50)
INSERT INTO Ventas_Cab VALUES ('VT000014', '2025-04-10', 'C0004', 'V0002', 3600.00)
INSERT INTO Ventas_Cab VALUES ('VT000015', '2025-05-22', 'C0005', 'V0001', 1230.80)
INSERT INTO Ventas_Cab VALUES ('VT000016', '2025-06-18', 'C0001', 'V0003', 540.25)
INSERT INTO Ventas_Cab VALUES ('VT000017', '2025-07-09', 'C0002', 'V0002', 2890.00)
INSERT INTO Ventas_Cab VALUES ('VT000018', '2025-08-25', 'C0003', 'V0001', 1670.30)
INSERT INTO Ventas_Cab VALUES ('VT000019', '2025-09-14', 'C0004', 'V0003', 450.90)
INSERT INTO Ventas_Cab VALUES ('VT000020', '2025-10-30', 'C0005', 'V0002', 2780.50)
INSERT INTO Ventas_Cab VALUES ('VT000021', '2025-11-08', 'C0001', 'V0001', 1920.00)
INSERT INTO Ventas_Cab VALUES ('VT000022', '2025-12-20', 'C0002', 'V0003', 3150.75)

-- Ventas_Cab - Año 2026
INSERT INTO Ventas_Cab VALUES ('VT000023', '2026-01-15', 'C0003', 'V0002', 860.40)
INSERT INTO Ventas_Cab VALUES ('VT000024', '2026-02-10', 'C0004', 'V0001', 1540.00)
INSERT INTO Ventas_Cab VALUES ('VT000025', '2026-03-05', 'C0005', 'V0003', 2200.90)
GO

-- Categorias
INSERT INTO Categorias (nom_cat) VALUES ('Tecnologia')
INSERT INTO Categorias (nom_cat) VALUES ('Oficina')
INSERT INTO Categorias (nom_cat) VALUES ('Hogar')
INSERT INTO Categorias (nom_cat) VALUES ('Alimentos')
INSERT INTO Categorias (nom_cat) VALUES ('Limpieza')
GO

-- Articulos
INSERT INTO Articulos VALUES ('A0001', 'Laptop HP Pavilion 15', 'Unidad', 3500.00, 25, 1)
INSERT INTO Articulos VALUES ('A0002', 'Mouse Logitech MX', 'Unidad', 180.50, 100, 1)
INSERT INTO Articulos VALUES ('A0003', 'Papel Bond A4 500 hojas', 'Paquete', 22.90, 500, 2)
INSERT INTO Articulos VALUES ('A0004', 'Escritorio de Madera', 'Unidad', 650.00, 15, 3)
INSERT INTO Articulos VALUES ('A0005', 'Arroz Extra 5kg', 'Bolsa', 28.50, 200, 4)
INSERT INTO Articulos VALUES ('A0006', 'Detergente Bolivar 2.6kg', 'Bolsa', 32.90, 150, 5)
INSERT INTO Articulos VALUES ('A0007', 'Teclado Mecanico RGB', 'Unidad', 250.00, 60, 1)
INSERT INTO Articulos VALUES ('A0008', 'Archivador Oficio', 'Unidad', 8.50, 300, 2)
INSERT INTO Articulos VALUES ('A0009', 'Silla Ergonomica', 'Unidad', 890.00, 20, 3)
INSERT INTO Articulos VALUES ('A0010', 'Aceite Vegetal 1L', 'Botella', 12.80, 180, 4)
GO

-- Procedimientos Almacenados de Lectura Histórica

-- Procedure: Obtener listado de ventas por año
CREATE PROCEDURE sp_ListarVentasAnio
    @year int
AS
BEGIN
    SELECT
        v.num_vta,
        v.fec_vta,
        c.nom_cli,
        ve.nom_ven,
        v.tot_vta
    FROM Ventas_Cab v
    INNER JOIN Clientes c ON v.cod_cli = c.cod_cli
    INNER JOIN Vendedor ve ON v.cod_ven = ve.cod_ven
    WHERE YEAR(v.fec_vta) = @year
    ORDER BY v.fec_vta
END
GO

-- Procedimientos de Gestión de Catálogo

-- Procedure: Listar Categorías
CREATE PROCEDURE sp_ListarCategorias
AS
BEGIN
    SELECT cod_cat, nom_cat FROM Categorias ORDER BY nom_cat
END
GO

-- Procedure: Listar Artículos
CREATE PROCEDURE sp_ListarArticulos
AS
BEGIN
    SELECT
        a.cod_art,
        a.nom_art,
        a.uni_med,
        a.pre_art,
        a.stk_art,
        a.cod_cat,
        c.nom_cat
    FROM Articulos a
    INNER JOIN Categorias c ON a.cod_cat = c.cod_cat
    ORDER BY a.cod_art
END
GO

-- Procedure: Insertar Nuevo Artículo
CREATE PROCEDURE sp_InsertarArticulo
    @cod_art char(5),
    @nom_art varchar(50),
    @uni_med varchar(25),
    @pre_art decimal(7,2),
    @stk_art int,
    @cod_cat int
AS
BEGIN
    INSERT INTO Articulos (cod_art, nom_art, uni_med, pre_art, stk_art, cod_cat)
    VALUES (@cod_art, @nom_art, @uni_med, @pre_art, @stk_art, @cod_cat)
END
GO

PRINT '=== BDVENTAS2025 creada correctamente ==='
PRINT '=== Tablas, datos y procedures listos ==='
GO
