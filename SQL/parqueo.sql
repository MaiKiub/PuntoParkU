--  sudo /opt/lampp/manager-linux-x64.run

-- 1. CREACIÓN DE LA BASE DE DATOS
CREATE DATABASE IF NOT EXISTS sistema_parqueo;
USE sistema_parqueo;

-- 2. TABLA DE FIDELIZACION (Se crea primero porque Cliente depende de ella)
CREATE TABLE Fidelizacion (
                              id_fidelizacion INT AUTO_INCREMENT PRIMARY KEY,
                              categoria ENUM('Oro', 'Plata', 'Cobre') NOT NULL,
                              descuento DECIMAL(5,2) NOT NULL DEFAULT 0.00
) ENGINE=InnoDB;

-- 3. TABLA DE USUARIOS
CREATE TABLE Usuario (
                         id_usuario INT AUTO_INCREMENT PRIMARY KEY,
                         nombre VARCHAR(40) NOT NULL,
                         apellido VARCHAR(40) NOT NULL,
                         tipo_documento ENUM('CC', 'CE', 'TI', 'Pasaporte') NOT NULL,
                         numero_documento VARCHAR(20) UNIQUE NOT NULL,
                         correo VARCHAR(100) UNIQUE NOT NULL,
                         telefono VARCHAR(15),
                         contrasena VARCHAR(255) NOT NULL,
                         fecha_registro DATETIME DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- 4. TABLA CLIENTES
CREATE TABLE Cliente (
                         id_cliente INT PRIMARY KEY,
                         id_fidelizacion INT,
                         CONSTRAINT fk_cliente_usuario FOREIGN KEY (id_cliente) REFERENCES Usuario(id_usuario) ON DELETE CASCADE,
                         CONSTRAINT fk_cliente_fidelizacion FOREIGN KEY (id_fidelizacion) REFERENCES Fidelizacion(id_fidelizacion)
) ENGINE=InnoDB;

-- 5. TABLA EMPLEADOS
CREATE TABLE Empleado (
                          id_empleado INT PRIMARY KEY,
                          cargo ENUM('Administrador', 'Operador') NOT NULL,
                          fecha_contratacion DATE,
                          CONSTRAINT fk_empleado_usuario FOREIGN KEY (id_empleado) REFERENCES Usuario(id_usuario) ON DELETE CASCADE
) ENGINE=InnoDB;

-- 6. TABLA DE VEHICULOS
CREATE TABLE Vehiculo (
                          id_vehiculo INT AUTO_INCREMENT PRIMARY KEY,
                          placa VARCHAR(10) UNIQUE NOT NULL,
                          tipo ENUM('Carro', 'Moto', 'Bicicleta') NOT NULL,
                          marca VARCHAR(30),
                          color VARCHAR(20),
                          anio INT,
                          id_cliente INT NOT NULL,
                          CONSTRAINT fk_vehiculo_cliente FOREIGN KEY (id_cliente) REFERENCES Cliente(id_cliente)
) ENGINE=InnoDB;

-- 7. TABLA DE TARIFAS
CREATE TABLE Tarifa (
                        id_tarifa INT AUTO_INCREMENT PRIMARY KEY,
                        descripcion VARCHAR(50) NOT NULL,
                        valor_hora DECIMAL(10,2) NOT NULL,
                        valor_fraccion DECIMAL(10,2),
                        valor_dia DECIMAL(10,2),
                        fecha_vigencia DATE
) ENGINE=InnoDB;

-- 8. TABLA PARQUEO
CREATE TABLE Parqueo (
                         id_parqueo INT AUTO_INCREMENT PRIMARY KEY,
                         id_vehiculo INT NOT NULL,
                         hora_entrada DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
                         hora_salida DATETIME,
                         id_tarifa INT,
                         metodo_pago ENUM('Efectivo', 'Tarjeta', 'Transferencia', 'QR'),
                         costo DECIMAL(10,2),
                         id_empleado INT,
                         CONSTRAINT fk_parqueo_vehiculo FOREIGN KEY (id_vehiculo) REFERENCES Vehiculo(id_vehiculo),
                         CONSTRAINT fk_parqueo_tarifa FOREIGN KEY (id_tarifa) REFERENCES Tarifa(id_tarifa),
                         CONSTRAINT fk_parqueo_empleado FOREIGN KEY (id_empleado) REFERENCES Empleado(id_empleado)
) ENGINE=InnoDB;

-- 9. TABLA DE TICKETS
CREATE TABLE Ticket (
                        id_ticket INT AUTO_INCREMENT PRIMARY KEY,
                        id_parqueo INT NOT NULL,
                        subtotal DECIMAL(10,2),
                        descuento DECIMAL(10,2),
                        total DECIMAL(10,2),
                        fecha_emision DATETIME DEFAULT CURRENT_TIMESTAMP,
                        CONSTRAINT fk_ticket_parqueo FOREIGN KEY (id_parqueo) REFERENCES Parqueo(id_parqueo)
) ENGINE=InnoDB;

-- 10. TRIGGERS PARA LÓGICA DE NEGOCIO

DELIMITER //

-- Evitar que un vehículo entre si ya está adentro
CREATE TRIGGER evitar_doble_entrada
    BEFORE INSERT ON Parqueo
    FOR EACH ROW
BEGIN
    IF EXISTS (SELECT 1 FROM Parqueo WHERE id_vehiculo = NEW.id_vehiculo AND hora_salida IS NULL) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Error: El vehículo ya se encuentra en el parqueadero.';
END IF;
END//

-- Calcular costo automáticamente al registrar salida (basado en horas)
CREATE TRIGGER calcular_costo_salida
    BEFORE UPDATE ON Parqueo
    FOR EACH ROW
BEGIN
    IF NEW.hora_salida IS NOT NULL AND OLD.hora_salida IS NULL THEN
        SET NEW.costo = CEIL(TIMESTAMPDIFF(MINUTE, OLD.hora_entrada, NEW.hora_salida) / 60) * (SELECT valor_hora FROM Tarifa WHERE id_tarifa = NEW.id_tarifa);
END IF;
END//

DELIMITER ;


-- Pruebas
-- 1. Insertar la fidelización
INSERT INTO Fidelizacion (categoria, descuento)
VALUES ('Oro', 15.00), ('Plata', 10.00), ('Cobre', 5.00);

-- 2. Insertar un Usuario
INSERT INTO Usuario (nombre, apellido, tipo_documento, numero_documento, correo, telefono, contrasena)
VALUES ('Juan', 'Perez', 'CC', '12345678', 'juan@correo.com', '3001234567', 'password123');

-- 3. Convertir ese usuario en Cliente
INSERT INTO Cliente (id_cliente, id_fidelizacion)
VALUES (1, 1);

-- 4. Insertar Empleado
INSERT INTO Usuario (nombre, apellido, tipo_documento, numero_documento, correo, telefono, contrasena)
VALUES ('Admin', 'Sena', 'CC', '87654321', 'admin@parqueo.com', '3109876543', 'admin_pass');
INSERT INTO Empleado (id_empleado, cargo, fecha_contratacion)
VALUES (2, 'Administrador', '2024-01-01');

-- 5. Registro Vehículo
INSERT INTO Vehiculo (placa, tipo, marca, color, anio, id_cliente)
VALUES ('ABC123', 'Carro', 'Toyota', 'Rojo', 2022, 1);

-- 6. La Tarifa
INSERT INTO Tarifa (descripcion, valor_hora, valor_fraccion, valor_dia, fecha_vigencia)
VALUES ('Tarifa Plena Carro', 5000.00, 1500.00, 35000.00, CURDATE());

-- 7. Entrada al Parqueo
INSERT INTO Parqueo (id_vehiculo, id_tarifa, id_empleado, metodo_pago)
VALUES (1, 1, 2, 'Efectivo');

-- 8. Salida del parqueo
UPDATE Parqueo
SET hora_salida = DATE_ADD(hora_entrada, INTERVAL 2 HOUR)
WHERE id_parqueo = 1;

-- 9. Ticket (Simulado)
INSERT INTO Ticket (id_parqueo, subtotal, descuento, total)
SELECT
    id_parqueo,
    costo,
    (costo * 0.15),
    (costo - (costo * 0.15))
FROM Parqueo
WHERE id_parqueo = 1;

UPDATE Parqueo
SET hora_salida = DATE_ADD(hora_entrada, INTERVAL 2 HOUR)
WHERE id_parqueo = 1;




-- Esto es BORRAR
DROP DATABASE sistema_parqueo;