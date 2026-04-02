/* 
    Proyecto: Base de datos de ventas
    Generado desde cero a partir del avance proporcionado por el usuario
    Incluye:
    - Creación de base de datos
    - Tablas
    - Restricciones
    - Datos de ejemplo extraídos del avance
    - Stored procedures solicitados
    - Ejemplos de uso
*/
USE master;
GO

IF DB_ID('bdProyecto') IS NOT NULL
BEGIN
    ALTER DATABASE bdProyecto SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE bdProyecto;
END
GO

CREATE DATABASE bdProyecto;
GO

USE bdProyecto;
GO

/* =========================
   1) TABLAS
   ========================= */
CREATE TABLE dbo.Cliente
(
    IdCliente NCHAR(5) NOT NULL,
    Nombre    NVARCHAR(80) NOT NULL,
    Pais      NVARCHAR(30) NULL,
    Ciudad    NVARCHAR(40) NULL,
    CONSTRAINT PK_Cliente PRIMARY KEY (IdCliente)
);
GO

CREATE TABLE dbo.Producto
(
    IdProducto  INT IDENTITY(1,1) NOT NULL,
    Nombre      NVARCHAR(100) NOT NULL,
    Precio      MONEY NOT NULL,
    Existencia  INT NOT NULL,
    CONSTRAINT PK_Producto PRIMARY KEY (IdProducto),
    CONSTRAINT CHK_Producto_Precio CHECK (Precio >= 0),
    CONSTRAINT CHK_Producto_Existencia CHECK (Existencia >= 0)
);
GO

CREATE TABLE dbo.Venta
(
    IdVenta    INT IDENTITY(1,1) NOT NULL,
    Fecha      DATETIME NOT NULL CONSTRAINT DF_Venta_Fecha DEFAULT(GETDATE()),
    IdCliente  NCHAR(5) NOT NULL,
    CONSTRAINT PK_Venta PRIMARY KEY (IdVenta),
    CONSTRAINT FK_Venta_Cliente FOREIGN KEY (IdCliente)
        REFERENCES dbo.Cliente(IdCliente)
);
GO

CREATE TABLE dbo.DetalleVenta
(
    IdVenta       INT NOT NULL,
    IdProducto    INT NOT NULL,
    PrecioVenta   MONEY NOT NULL,
    Cantidad      INT NOT NULL,
    CONSTRAINT PK_DetalleVenta PRIMARY KEY (IdVenta, IdProducto),
    CONSTRAINT FK_DetalleVenta_Venta FOREIGN KEY (IdVenta)
        REFERENCES dbo.Venta(IdVenta),
    CONSTRAINT FK_DetalleVenta_Producto FOREIGN KEY (IdProducto)
        REFERENCES dbo.Producto(IdProducto),
    CONSTRAINT CHK_DetalleVenta_Precio CHECK (PrecioVenta >= 0),
    CONSTRAINT CHK_DetalleVenta_Cantidad CHECK (Cantidad > 0)
);
GO

/* =========================
   2) DATOS INICIALES
   ========================= */
INSERT INTO dbo.Cliente (IdCliente, Nombre, Pais, Ciudad)
VALUES
(N'ALFKI', N'Alfreds Futterkiste', N'Germany', N'Berlin'),
(N'ANATR', N'Ana Trujillo Emparedados y helados', N'Mexico', N'México D.F.'),
(N'ANTON', N'Antonio Moreno Taquería', N'Mexico', N'México D.F.'),
(N'AROUT', N'Around the Horn', N'UK', N'London'),
(N'BERGS', N'Berglunds snabbköp', N'Sweden', N'Luleå'),
(N'BLAUS', N'Blauer See Delikatessen', N'Germany', N'Mannheim'),
(N'BLONP', N'Blondesddsl père et fils', N'France', N'Strasbourg'),
(N'BOLID', N'Bólido Comidas preparadas', N'Spain', N'Madrid'),
(N'BONAP', N'Bon app''', N'France', N'Marseille'),
(N'BOTTM', N'Bottom-Dollar Markets', N'Canada', N'Tsawassen'),
(N'BSBEV', N'B''s Beverages', N'UK', N'London'),
(N'CACTU', N'Cactus Comidas para llevar', N'Argentina', N'Buenos Aires'),
(N'CENTC', N'Centro comercial Moctezuma', N'Mexico', N'México D.F.'),
(N'CHOPS', N'Chop-suey Chinese', N'Switzerland', N'Bern'),
(N'COMMI', N'Comércio Mineiro', N'Brazil', N'Sao Paulo'),
(N'CONSH', N'Consolidated Holdings', N'UK', N'London'),
(N'DRACD', N'Drachenblut Delikatessen', N'Germany', N'Aachen'),
(N'DUMON', N'Du monde entier', N'France', N'Nantes'),
(N'EASTC', N'Eastern Connection', N'UK', N'London'),
(N'ERNSH', N'Ernst Handel', N'Austria', N'Graz'),
(N'FAMIA', N'Familia Arquibaldo', N'Brazil', N'Sao Paulo'),
(N'FISSA', N'FISSA Fabrica Inter. Salchichas S.A.', N'Spain', N'Madrid'),
(N'FOLIG', N'Folies gourmandes', N'France', N'Lille'),
(N'FOLKO', N'Folk och fä HB', N'Sweden', N'Bräcke'),
(N'FRANK', N'Frankenversand', N'Germany', N'München'),
(N'FRANR', N'France restauration', N'France', N'Nantes'),
(N'FRANS', N'Franchi S.p.A.', N'Italy', N'Torino'),
(N'FURIB', N'Furia Bacalhau e Frutos do Mar', N'Portugal', N'Lisboa'),
(N'GALED', N'Galería del gastrónomo', N'Spain', N'Barcelona'),
(N'GODOS', N'Godos Cocina Típica', N'Spain', N'Sevilla'),
(N'GOURL', N'Gourmet Lanchonetes', N'Brazil', N'Campinas'),
(N'GREAL', N'Great Lakes Food Market', N'USA', N'Eugene'),
(N'GROSR', N'GROSELLA-Restaurante', N'Venezuela', N'Caracas'),
(N'HANAR', N'Hanari Carnes', N'Brazil', N'Rio de Janeiro'),
(N'HILAA', N'HILARION-Abastos', N'Venezuela', N'San Cristóbal'),
(N'HUNGC', N'Hungry Coyote Import Store', N'USA', N'Elgin'),
(N'HUNGO', N'Hungry Owl All-Night Grocers', N'Ireland', N'Cork'),
(N'ISLAT', N'Island Trading', N'UK', N'Cowes'),
(N'KOENE', N'Königlich Essen', N'Germany', N'Brandenburg'),
(N'LACOR', N'La corne d''abondance', N'France', N'Versailles'),
(N'LAMAI', N'La maison d''Asie', N'France', N'Toulouse'),
(N'LAUGB', N'Laughing Bacchus Wine Cellars', N'Canada', N'Vancouver'),
(N'LAZYK', N'Lazy K Kountry Store', N'USA', N'Walla Walla'),
(N'LEHMS', N'Lehmanns Marktstand', N'Germany', N'Frankfurt a.M.'),
(N'LETSS', N'Let''s Stop N Shop', N'USA', N'San Francisco'),
(N'LILAS', N'LILA-Supermercado', N'Venezuela', N'Barquisimeto'),
(N'LINOD', N'LINO-Delicateses', N'Venezuela', N'I. de Margarita'),
(N'LONEP', N'Lonesome Pine Restaurant', N'USA', N'Portland'),
(N'MAGAA', N'Magazzini Alimentari Riuniti', N'Italy', N'Bergamo'),
(N'MAISD', N'Maison Dewey', N'Belgium', N'Bruxelles'),
(N'MEREP', N'Mère Paillarde', N'Canada', N'Montréal'),
(N'MORGK', N'Morgenstern Gesundkost', N'Germany', N'Leipzig'),
(N'NORTS', N'North/South', N'UK', N'London'),
(N'OCEAN', N'Océano Atlántico Ltda.', N'Argentina', N'Buenos Aires'),
(N'OLDWO', N'Old World Delicatessen', N'USA', N'Anchorage'),
(N'OTTIK', N'Ottilies Käseladen', N'Germany', N'Köln'),
(N'PARIS', N'Paris spécialités', N'France', N'Paris'),
(N'PERIC', N'Pericles Comidas clásicas', N'Mexico', N'México D.F.'),
(N'PICCO', N'Piccolo und mehr', N'Austria', N'Salzburg'),
(N'PRINI', N'Princesa Isabel Vinhos', N'Portugal', N'Lisboa'),
(N'QUEDE', N'Que Delícia', N'Brazil', N'Rio de Janeiro'),
(N'QUEEN', N'Queen Cozinha', N'Brazil', N'Sao Paulo'),
(N'QUICK', N'QUICK-Stop', N'Germany', N'Cunewalde'),
(N'RANCH', N'Rancho grande', N'Argentina', N'Buenos Aires'),
(N'RATTC', N'Rattlesnake Canyon Grocery', N'USA', N'Albuquerque'),
(N'REGGC', N'Reggiani Caseifici', N'Italy', N'Reggio Emilia'),
(N'RICAR', N'Ricardo Adocicados', N'Brazil', N'Rio de Janeiro'),
(N'RICSU', N'Richter Supermarkt', N'Switzerland', N'Genève'),
(N'ROMEY', N'Romero y tomillo', N'Spain', N'Madrid'),
(N'SANTG', N'Santé Gourmet', N'Norway', N'Stavern'),
(N'SAVEA', N'Save-a-lot Markets', N'USA', N'Boise'),
(N'SEVES', N'Seven Seas Imports', N'UK', N'London'),
(N'SIMOB', N'Simons bistro', N'Denmark', N'Kobenhavn'),
(N'SPECD', N'Spécialités du monde', N'France', N'Paris'),
(N'SPLIR', N'Split Rail Beer & Ale', N'USA', N'Lander'),
(N'SUPRD', N'Suprêmes délices', N'Belgium', N'Charleroi'),
(N'THEBI', N'The Big Cheese', N'USA', N'Portland'),
(N'THECR', N'The Cracker Box', N'USA', N'Butte'),
(N'TOMSP', N'Toms Spezialitäten', N'Germany', N'Münster'),
(N'TORTU', N'Tortuga Restaurante', N'Mexico', N'México D.F.'),
(N'TRADH', N'Tradição Hipermercados', N'Brazil', N'Sao Paulo'),
(N'TRAIH', N'Trail''s Head Gourmet Provisioners', N'USA', N'Kirkland'),
(N'VAFFE', N'Vaffeljernet', N'Denmark', N'Århus'),
(N'VICTE', N'Victuailles en stock', N'France', N'Lyon'),
(N'VINET', N'Vins et alcools Chevalier', N'France', N'Reims'),
(N'WANDK', N'Die Wandernde Kuh', N'Germany', N'Stuttgart'),
(N'WARTH', N'Wartian Herkku', N'Finland', N'Oulu'),
(N'WELLI', N'Wellington Importadora', N'Brazil', N'Resende'),
(N'WHITC', N'White Clover Markets', N'USA', N'Seattle'),
(N'WILMK', N'Wilman Kala', N'Finland', N'Helsinki'),
(N'WOLZA', N'Wolski  Zajazd', N'Poland', N'Warszawa');
GO
SET IDENTITY_INSERT dbo.Producto ON;
GO
INSERT INTO dbo.Producto (IdProducto, Nombre, Precio, Existencia)
VALUES
(1, N'Chai', 18.0000, 39),
(2, N'Chang', 19.0000, 17),
(3, N'Aniseed Syrup', 10.0000, 13),
(4, N'Chef Anton''s Cajun Seasoning', 22.0000, 53),
(5, N'Chef Anton''s Gumbo Mix', 21.3500, 0),
(6, N'Grandma''s Boysenberry Spread', 25.0000, 120),
(7, N'Uncle Bob''s Organic Dried Pears', 30.0000, 15),
(8, N'Northwoods Cranberry Sauce', 40.0000, 6),
(9, N'Mishi Kobe Niku', 97.0000, 29),
(10, N'Ikura', 31.0000, 31),
(11, N'Queso Cabrales', 21.0000, 22),
(12, N'Queso Manchego La Pastora', 38.0000, 86),
(13, N'Konbu', 6.0000, 24),
(14, N'Tofu', 23.2500, 35),
(15, N'Genen Shouyu', 15.5000, 39),
(16, N'Pavlova', 17.4500, 29),
(17, N'Alice Mutton', 39.0000, 0),
(18, N'Carnarvon Tigers', 62.5000, 42),
(19, N'Teatime Chocolate Biscuits', 9.2000, 25),
(20, N'Sir Rodney''s Marmalade', 81.0000, 40),
(21, N'Sir Rodney''s Scones', 10.0000, 3),
(22, N'Gustaf''s Knäckebröd', 21.0000, 104),
(23, N'Tunnbröd', 9.0000, 61),
(24, N'Guaraná Fantástica', 4.5000, 20),
(25, N'NuNuCa Nuß-Nougat-Creme', 14.0000, 76),
(26, N'Gumbär Gummibärchen', 31.2300, 15),
(27, N'Schoggi Schokolade', 43.9000, 49),
(28, N'Rössle Sauerkraut', 45.6000, 26),
(29, N'Thüringer Rostbratwurst', 123.7900, 0),
(30, N'Nord-Ost Matjeshering', 25.8900, 10),
(31, N'Gorgonzola Telino', 12.5000, 0),
(32, N'Mascarpone Fabioli', 32.0000, 9),
(33, N'Geitost', 2.5000, 112),
(34, N'Sasquatch Ale', 14.0000, 111),
(35, N'Steeleye Stout', 18.0000, 20),
(36, N'Inlagd Sill', 19.0000, 112),
(37, N'Gravad lax', 26.0000, 11),
(38, N'Côte de Blaye', 263.5000, 17),
(39, N'Chartreuse verte', 18.0000, 69),
(40, N'Boston Crab Meat', 18.4000, 123),
(41, N'Jack''s New England Clam Chowder', 9.6500, 85),
(42, N'Singaporean Hokkien Fried Mee', 14.0000, 26),
(43, N'Ipoh Coffee', 46.0000, 17),
(44, N'Gula Malacca', 19.4500, 27),
(45, N'Rogede sild', 9.5000, 5),
(46, N'Spegesild', 12.0000, 95),
(47, N'Zaanse koeken', 9.5000, 36),
(48, N'Chocolade', 12.7500, 15),
(49, N'Maxilaku', 20.0000, 10),
(50, N'Valkoinen suklaa', 16.2500, 65),
(51, N'Manjimup Dried Apples', 53.0000, 20),
(52, N'Filo Mix', 7.0000, 38),
(53, N'Perth Pasties', 32.8000, 0),
(54, N'Tourtière', 7.4500, 21),
(55, N'Pâté chinois', 24.0000, 115),
(56, N'Gnocchi di nonna Alice', 38.0000, 21),
(57, N'Ravioli Angelo', 19.5000, 36),
(58, N'Escargots de Bourgogne', 13.2500, 62),
(59, N'Raclette Courdavault', 55.0000, 79),
(60, N'Camembert Pierrot', 34.0000, 19),
(61, N'Sirop d''érable', 28.5000, 113),
(62, N'Tarte au sucre', 49.3000, 17),
(63, N'Vegie-spread', 43.9000, 24),
(64, N'Wimmers gute Semmelknödel', 33.2500, 22),
(65, N'Louisiana Fiery Hot Pepper Sauce', 21.0500, 76),
(66, N'Louisiana Hot Spiced Okra', 17.0000, 4),
(67, N'Laughing Lumberjack Lager', 14.0000, 52),
(68, N'Scottish Longbreads', 12.5000, 6),
(69, N'Gudbrandsdalsost', 36.0000, 26),
(70, N'Outback Lager', 15.0000, 15),
(71, N'Flotemysost', 21.5000, 26),
(72, N'Mozzarella di Giovanni', 34.8000, 14),
(73, N'Röd Kaviar', 15.0000, 101),
(74, N'Longlife Tofu', 10.0000, 4),
(75, N'Rhönbräu Klosterbier', 7.7500, 125),
(76, N'Lakkalikööri', 18.0000, 57),
(77, N'Original Frankfurter grüne Soße', 13.0000, 32);
GO
SET IDENTITY_INSERT dbo.Producto OFF;
GO

/* =========================
   3) STORED PROCEDURES
   ========================= */

-- SP 1: Buscar cliente por nombre
CREATE OR ALTER PROCEDURE dbo.sp_BuscarClientePorNombre
    @Nombre NVARCHAR(80)
AS
BEGIN
    SET NOCOUNT ON;

    SELECT IdCliente, Nombre, Pais, Ciudad
    FROM dbo.Cliente
    WHERE Nombre LIKE N'%' + @Nombre + N'%'
    ORDER BY Nombre;
END
GO

-- SP 2: Consultar producto
CREATE OR ALTER PROCEDURE dbo.sp_ConsultarProducto
    @IdProducto INT
AS
BEGIN
    SET NOCOUNT ON;

    SELECT IdProducto, Nombre, Precio, Existencia
    FROM dbo.Producto
    WHERE IdProducto = @IdProducto;
END
GO

-- SP 3: Registrar venta con un solo producto
-- Requisitos cubiertos:
-- 1. Manejo de errores y transacciones
-- 2. Inserta la venta con fecha actual y valida cliente
-- 3. Registra detalle validando producto, precio actual y stock
-- 4. Actualiza la existencia
CREATE OR ALTER PROCEDURE dbo.sp_RegistrarVenta
    @IdCliente  NCHAR(5),
    @IdProducto INT,
    @Cantidad   INT
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;

    DECLARE @IdVenta INT,
            @PrecioActual MONEY,
            @ExistenciaActual INT;

    BEGIN TRY
        IF @Cantidad IS NULL OR @Cantidad <= 0
            THROW 50001, 'La cantidad debe ser mayor a cero.', 1;

        IF NOT EXISTS (SELECT 1 FROM dbo.Cliente WHERE IdCliente = @IdCliente)
            THROW 50002, 'El cliente no existe.', 1;

        IF NOT EXISTS (SELECT 1 FROM dbo.Producto WHERE IdProducto = @IdProducto)
            THROW 50003, 'El producto no existe.', 1;

        SELECT 
            @PrecioActual = Precio,
            @ExistenciaActual = Existencia
        FROM dbo.Producto
        WHERE IdProducto = @IdProducto;

        IF @ExistenciaActual < @Cantidad
            THROW 50004, 'No hay existencia suficiente para realizar la venta.', 1;

        BEGIN TRANSACTION;

            INSERT INTO dbo.Venta (Fecha, IdCliente)
            VALUES (GETDATE(), @IdCliente);

            SET @IdVenta = SCOPE_IDENTITY();

            IF EXISTS (
                SELECT 1
                FROM dbo.DetalleVenta
                WHERE IdVenta = @IdVenta
                  AND IdProducto = @IdProducto
            )
                THROW 50005, 'El producto ya existe en el detalle de esta venta.', 1;

            INSERT INTO dbo.DetalleVenta (IdVenta, IdProducto, PrecioVenta, Cantidad)
            VALUES (@IdVenta, @IdProducto, @PrecioActual, @Cantidad);

            UPDATE dbo.Producto
            SET Existencia = Existencia - @Cantidad
            WHERE IdProducto = @IdProducto;

        COMMIT TRANSACTION;

        SELECT 
            @IdVenta AS IdVenta,
            @IdCliente AS IdCliente,
            @IdProducto AS IdProducto,
            @Cantidad AS Cantidad,
            @PrecioActual AS PrecioVenta,
            (@PrecioActual * @Cantidad) AS Importe;
    END TRY
    BEGIN CATCH
        IF @@TRANCOUNT > 0
            ROLLBACK TRANSACTION;

        DECLARE @Mensaje NVARCHAR(4000) = ERROR_MESSAGE(),
                @Numero  INT = ERROR_NUMBER(),
                @Estado  INT = ERROR_STATE();

        THROW @Numero, @Mensaje, @Estado;
    END CATCH
END
GO

-- SP 4: Registrar un cliente nuevo
CREATE OR ALTER PROCEDURE dbo.sp_InsertarCliente
    @IdCliente NCHAR(5),
    @Nombre    NVARCHAR(80),
    @Pais      NVARCHAR(30) = NULL,
    @Ciudad    NVARCHAR(40) = NULL
AS
BEGIN
    SET NOCOUNT ON;

    IF EXISTS (SELECT 1 FROM dbo.Cliente WHERE IdCliente = @IdCliente)
        THROW 50006, 'Ya existe un cliente con ese IdCliente.', 1;

    INSERT INTO dbo.Cliente (IdCliente, Nombre, Pais, Ciudad)
    VALUES (@IdCliente, @Nombre, @Pais, @Ciudad);

    SELECT IdCliente, Nombre, Pais, Ciudad
    FROM dbo.Cliente
    WHERE IdCliente = @IdCliente;
END
GO

-- SP 5: Consultar ventas con detalle
CREATE OR ALTER PROCEDURE dbo.sp_ConsultarVentas
AS
BEGIN
    SET NOCOUNT ON;

    SELECT 
        v.IdVenta,
        v.Fecha,
        v.IdCliente,
        c.Nombre AS NombreCliente,
        d.IdProducto,
        p.Nombre AS NombreProducto,
        d.PrecioVenta,
        d.Cantidad,
        (d.PrecioVenta * d.Cantidad) AS Subtotal
    FROM dbo.Venta v
    INNER JOIN dbo.Cliente c
        ON c.IdCliente = v.IdCliente
    INNER JOIN dbo.DetalleVenta d
        ON d.IdVenta = v.IdVenta
    INNER JOIN dbo.Producto p
        ON p.IdProducto = d.IdProducto
    ORDER BY v.IdVenta, d.IdProducto;
END
GO

/* =========================
   4) EJEMPLOS DE USO
   ========================= */
-- EXEC dbo.sp_BuscarClientePorNombre @Nombre = N'Juan';
-- EXEC dbo.sp_ConsultarProducto @IdProducto = 1;
-- EXEC dbo.sp_InsertarCliente @IdCliente = N'JDIEG', @Nombre = N'Juan Diego', @Pais = N'Mexico', @Ciudad = N'Monterrey';
-- EXEC dbo.sp_RegistrarVenta @IdCliente = N'ALFKI', @IdProducto = 1, @Cantidad = 2;
-- EXEC dbo.sp_ConsultarVentas;
GO
