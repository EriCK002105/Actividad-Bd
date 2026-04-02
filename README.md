# Base de Datos de Ventas - SQL Server

## Descripción General

Este proyecto implementa una base de datos relacional para la gestión de ventas. Permite administrar clientes, productos, ventas y el detalle de cada venta mediante el uso de SQL Server.

El sistema incluye la creación de tablas, inserción de datos iniciales y stored procedures que permiten realizar operaciones clave del sistema.

---

## Objetivo

Desarrollar una base de datos funcional que permita:

* Registrar clientes
* Administrar productos
* Realizar ventas
* Consultar información de ventas
* Aplicar validaciones e integridad de datos

---

## Estructura de la Base de Datos

### Tabla: Cliente

Almacena la información de los clientes.

Campos:

* IdCliente (PK)
* Nombre
* Pais
* Ciudad

---

### Tabla: Producto

Contiene los productos disponibles para venta.

Campos:

* IdProducto (PK)
* Nombre
* Precio
* Existencia

Restricciones:

* Precio >= 0
* Existencia >= 0

---

### Tabla: Venta

Registra las ventas realizadas.

Campos:

* IdVenta (PK)
* Fecha
* IdCliente (FK)

---

### Tabla: DetalleVenta

Almacena el detalle de cada venta.

Campos:

* IdVenta (FK)
* IdProducto (FK)
* PrecioVenta
* Cantidad

---

## Relaciones

* Un cliente puede tener muchas ventas
* Una venta puede tener múltiples productos
* Un producto puede aparecer en varias ventas

---

## Stored Procedures

### 1. sp_BuscarClientePorNombre

Descripción:
Permite buscar clientes mediante coincidencias parciales en el nombre.

Parámetro:

* @Nombre

Funcionamiento:

* Realiza una búsqueda con LIKE
* Ordena resultados por nombre

---

### 2. sp_ConsultarProducto

Descripción:
Consulta la información de un producto específico.

Parámetro:

* @IdProducto

---

### 3. sp_RegistrarVenta

Descripción:
Registra una venta de un producto a un cliente.

Parámetros:

* @IdCliente
* @IdProducto
* @Cantidad

Funcionamiento:

1. Valida que la cantidad sea mayor a cero
2. Verifica que el cliente exista
3. Verifica que el producto exista
4. Consulta precio y existencia actual
5. Valida disponibilidad de stock
6. Inicia transacción
7. Inserta registro en Venta
8. Inserta detalle en DetalleVenta
9. Actualiza inventario
10. Confirma la transacción

Manejo de errores:

* Uso de TRY/CATCH
* Rollback en caso de error

---

### 4. sp_InsertarCliente

Descripción:
Inserta un nuevo cliente en la base de datos.

Parámetros:

* @IdCliente
* @Nombre
* @Pais
* @Ciudad

Validación:

* No permite IDs duplicados

---

### 5. sp_ConsultarVentas

Descripción:
Consulta todas las ventas con su detalle completo.

Incluye:

* Información del cliente
* Información del producto
* Subtotales

---

## Requerimientos Cumplidos

* Uso de llaves primarias y foráneas
* Integridad referencial
* Validaciones con CHECK
* Stored Procedures funcionales
* Manejo de errores
* Uso de transacciones
* Control de inventario

---

## Ejemplos de Uso

```sql
EXEC sp_BuscarClientePorNombre 'Juan';

EXEC sp_ConsultarProducto 1;

EXEC sp_InsertarCliente 'JDIEG', 'Juan Diego', 'Mexico', 'Monterrey';

EXEC sp_RegistrarVenta 'ALFKI', 1, 2;

EXEC sp_ConsultarVentas;
```

---

## Consideraciones Técnicas

* Base de datos desarrollada en SQL Server
* Uso de buenas prácticas en diseño relacional
* Separación de lógica mediante stored procedures
* Manejo de errores para garantizar consistencia

---

## Autor
Erick Adrian Nunez Hernandez
