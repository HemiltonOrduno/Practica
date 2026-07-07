-- Active: 1772565691688@@127.0.0.1@3306@ventas.db

##La BD la cree directo desdel el dbms y aqui comence solo desde el use
USE `ventas.db`;


##Se creo la tabla con los campos que venian en el excel
create table reporte_ventas (
    id int(11) PRIMARY KEY AUTO_INCREMENT,
    fecha date NOT NULL,
    cliente VARCHAR (50) NOT NULL,
    producto VARCHAR(50) NOT NULL,
    cantidad int (6) NOT NULL,
    precio_unitario DECIMAL(6,2) NOT NULL,
    vendedorNombre VARCHAR (50),
    vendedorApellido VARCHAR (50),
    total_venta DECIMAL (6,2)
)


##Dado que venia un campo de una venta vacio y actualmente estoy viendo el tema de triggers
##Considere que seria una buena opcion agregarlo
DELIMITER $$
CREATE TRIGGER calcular_total_venta
BEFORE INSERT ON reporte_ventas
FOR EACH ROW
BEGIN
    DECLARE msg VARCHAR(100);

    IF NEW.cantidad <= 0 THEN
        SET msg = 'La cantidad debe ser mayor a cero';
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = msg;
    ELSE
        SET NEW.total_venta = NEW.cantidad * NEW.precio_unitario;
    END IF;
END$$
DELIMITER ;

## La insercion de los datos
INSERT INTO reporte_ventas
(id,fecha, cliente, producto, cantidad, precio_unitario, vendedorNombre, vendedorApellido)
VALUES
(1001,'2024-01-01', 'Empresa A', 'Laptop', 5, 1200.50, 'Juan', 'Perez'),
(1002,'2024-01-02', 'Empresa B', 'Mouse', 15, 25.00, 'Ana', 'Garcia'),
(1003,'2024-01-03', 'Empresa C', 'Monitor', 2, 300.00, 'Carlos', 'Ruiz'),
(1004,'2024-01-04', 'Empresa A', 'Teclado', 10, 45.99, 'Juan', 'Perez'),
(1005,'2024-01-05', 'Empresa D', 'Laptop', 3, 1200.50, 'Ana', 'Garcia'),
(1006,'2024-01-06', 'Empresa B', 'Monitor', 4, 300.00, 'Carlos', 'Ruiz'),
(1007,'2024-01-07', 'Empresa E', 'Cable HDMI', 20, 15.00, 'Juan', 'Perez'),
(1008,'2024-01-08', 'Empresa C', 'Mouse', 10, 25.00, 'Ana', 'Garcia'),
(1009,'2024-01-09', 'Empresa A', 'Teclado', 5, 45.99, 'Carlos', 'Ruiz'),
(1010,'2024-01-10', 'Empresa B', 'Laptop', 2, 1200.50, 'Juan', 'Perez');


select*from reporte_ventas;

##La que marcara error por que tienen cantidad en 0
INSERT INTO reporte_ventas
(id,fecha, cliente, producto, cantidad, precio_unitario, vendedorNombre, vendedorApellido)
VALUES
(1011,'2024-01-11', 'Empresa F', 'Laptop', 0, 1200.50, 'Juan', 'Perez');


