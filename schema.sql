-- ClubControl · Script de creación de la base de datos (MySQL / MariaDB · XAMPP)
CREATE DATABASE IF NOT EXISTS clubcontrol CHARACTER SET utf8mb4 COLLATE utf8mb4_spanish_ci;
USE clubcontrol;

CREATE TABLE roles (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(20) NOT NULL UNIQUE              -- cliente, personal, admin
) ENGINE=InnoDB;

CREATE TABLE usuarios (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(80) NOT NULL,
  email VARCHAR(120) NOT NULL UNIQUE,
  password_hash VARCHAR(255) NOT NULL,
  rol_id INT NOT NULL,
  fecha_alta DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (rol_id) REFERENCES roles(id)
) ENGINE=InnoDB;

CREATE TABLE eventos (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(100) NOT NULL,
  fecha DATE NOT NULL,
  aforo_maximo INT NOT NULL,
  precio_entrada DECIMAL(6,2) NOT NULL,
  activo TINYINT(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB;

CREATE TABLE entradas (
  id INT AUTO_INCREMENT PRIMARY KEY,
  evento_id INT NOT NULL,
  usuario_id INT NOT NULL,
  codigo VARCHAR(12) NOT NULL UNIQUE,
  estado ENUM('valida','usada','cancelada') NOT NULL DEFAULT 'valida',
  fecha_compra DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (evento_id) REFERENCES eventos(id),
  FOREIGN KEY (usuario_id) REFERENCES usuarios(id)
) ENGINE=InnoDB;

CREATE TABLE accesos (
  id INT AUTO_INCREMENT PRIMARY KEY,
  evento_id INT NOT NULL,
  entrada_id INT NULL,                            -- NULL si entra un invitado de lista
  tipo ENUM('entrada','salida') NOT NULL,
  fecha_hora DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  registrado_por INT NOT NULL,
  FOREIGN KEY (evento_id) REFERENCES eventos(id),
  FOREIGN KEY (entrada_id) REFERENCES entradas(id),
  FOREIGN KEY (registrado_por) REFERENCES usuarios(id)
) ENGINE=InnoDB;

CREATE TABLE mesas (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(40) NOT NULL,
  zona VARCHAR(40) NOT NULL,                      -- Pista, VIP, Terraza...
  capacidad INT NOT NULL,
  precio_reserva DECIMAL(6,2) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE reservas (
  id INT AUTO_INCREMENT PRIMARY KEY,
  evento_id INT NOT NULL,
  mesa_id INT NOT NULL,
  usuario_id INT NOT NULL,
  personas INT NOT NULL,
  estado ENUM('pendiente','confirmada') NOT NULL DEFAULT 'pendiente',
  UNIQUE (evento_id, mesa_id),                    -- una mesa solo se reserva una vez por noche
  FOREIGN KEY (evento_id) REFERENCES eventos(id),
  FOREIGN KEY (mesa_id) REFERENCES mesas(id),
  FOREIGN KEY (usuario_id) REFERENCES usuarios(id)
) ENGINE=InnoDB;

CREATE TABLE lista_invitados (
  id INT AUTO_INCREMENT PRIMARY KEY,
  evento_id INT NOT NULL,
  nombre_invitado VARCHAR(100) NOT NULL,
  creado_por INT NOT NULL,
  ha_accedido TINYINT(1) NOT NULL DEFAULT 0,
  FOREIGN KEY (evento_id) REFERENCES eventos(id),
  FOREIGN KEY (creado_por) REFERENCES usuarios(id)
) ENGINE=InnoDB;

CREATE TABLE categorias (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(50) NOT NULL                     -- Copas, Cervezas, Refrescos, Botellas...
) ENGINE=InnoDB;

CREATE TABLE productos (
  id INT AUTO_INCREMENT PRIMARY KEY,
  categoria_id INT NOT NULL,
  nombre VARCHAR(80) NOT NULL,
  precio DECIMAL(6,2) NOT NULL,
  disponible TINYINT(1) NOT NULL DEFAULT 1,
  FOREIGN KEY (categoria_id) REFERENCES categorias(id)
) ENGINE=InnoDB;

CREATE TABLE pedidos (
  id INT AUTO_INCREMENT PRIMARY KEY,
  evento_id INT NOT NULL,
  usuario_id INT NOT NULL,
  estado ENUM('pendiente','servido','cancelado') NOT NULL DEFAULT 'pendiente',
  total DECIMAL(8,2) NOT NULL DEFAULT 0,
  fecha_hora DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (evento_id) REFERENCES eventos(id),
  FOREIGN KEY (usuario_id) REFERENCES usuarios(id)
) ENGINE=InnoDB;

CREATE TABLE detalle_pedido (
  id INT AUTO_INCREMENT PRIMARY KEY,
  pedido_id INT NOT NULL,
  producto_id INT NOT NULL,
  cantidad INT NOT NULL,
  precio_unitario DECIMAL(6,2) NOT NULL,          -- precio en el momento de la compra
  FOREIGN KEY (pedido_id) REFERENCES pedidos(id),
  FOREIGN KEY (producto_id) REFERENCES productos(id)
) ENGINE=InnoDB;

-- Datos de prueba
INSERT INTO roles (nombre) VALUES ('cliente'),('personal'),('admin');
INSERT INTO categorias (nombre) VALUES ('Copas'),('Cervezas'),('Refrescos'),('Botellas');
INSERT INTO productos (categoria_id,nombre,precio) VALUES
 (1,'Ron cola',8.00),(1,'Gin tonic',9.00),(2,'Cerveza',4.00),(3,'Refresco',3.50),(4,'Botella de vodka',90.00);
INSERT INTO eventos (nombre,fecha,aforo_maximo,precio_entrada) VALUES ('Noche Latina','2027-01-16',300,10.00);
INSERT INTO mesas (nombre,zona,capacidad,precio_reserva) VALUES ('Mesa 1','VIP',8,150.00),('Mesa 2','Pista',6,80.00);

-- Aforo actual de un evento (consulta usada por la API de aforo):
-- SELECT SUM(tipo='entrada') - SUM(tipo='salida') AS aforo_actual FROM accesos WHERE evento_id = 1;
