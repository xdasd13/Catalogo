CREATE DATABASE tiendaCatalogo;
USE tiendaCatalogo;

CREATE TABLE categorias (
    categoriaId INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    descripcion TEXT
);

CREATE TABLE marcas (
    marcaId INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    descripcion TEXT
);

CREATE TABLE productos (
    productoId INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(150) NOT NULL,
    descripcion TEXT,
    precio DECIMAL(10,2) NOT NULL,
    stock INT DEFAULT 0,
    categoriaId INT,
    marcaId INT,
    activo BOOLEAN DEFAULT TRUE,
    fechaCreacion DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (categoriaId) REFERENCES categorias(categoriaId),
    FOREIGN KEY (marcaId) REFERENCES marcas(marcaId)
);

CREATE TABLE reportes (
    reporteId INT AUTO_INCREMENT PRIMARY KEY,
    titulo VARCHAR(150) NOT NULL,
    descripcion TEXT NULL,
    tipoReporte VARCHAR(50) DEFAULT 'inventario',
    archivoUrl VARCHAR(255) NULL,
    fechaGeneracion DATETIME DEFAULT CURRENT_TIMESTAMP,
    generadoPorSistema BOOLEAN DEFAULT FALSE,
    FOREIGN KEY (usuarioId) REFERENCES usuarios(usuarioId) ON DELETE SET NULL
) ENGINE=InnoDB;


-- Insertar categorías
INSERT INTO categorias (nombre, descripcion) VALUES
('Electrónica', 'Dispositivos electrónicos como móviles, tablets, computadoras.'),
('Ropa', 'Prendas de vestir para hombres, mujeres y niños.'),
('Hogar', 'Artículos para el hogar y decoración.'),
('Deportes', 'Equipamiento y ropa deportiva.');

-- Insertar marcas
INSERT INTO marcas (nombre, descripcion) VALUES
('Samsung', 'Marca líder en tecnología electrónica.'),
('Nike', 'Marca reconocida de ropa y calzado deportivo.'),
('LG', 'Marca de electrodomésticos y productos electrónicos.'),
('Adidas', 'Marca internacional de ropa deportiva.');

-- Insertar productos
INSERT INTO productos (nombre, descripcion, precio, stock, categoriaId, marcaId, activo) VALUES
('Smartphone Galaxy S21', 'Teléfono inteligente con pantalla AMOLED de 6.2 pulgadas.', 799.99, 25, 1, 1, TRUE),
('Camiseta deportiva Nike', 'Camiseta ligera y transpirable para actividades físicas.', 29.99, 100, 2, 2, TRUE),
('Televisor LG 55 pulgadas', 'Televisor 4K UHD con tecnología HDR.', 599.50, 15, 1, 3, TRUE),
('Zapatillas Adidas Running', 'Zapatillas cómodas y resistentes para correr.', 120.00, 50, 2, 4, TRUE),
('Sofá de tres plazas', 'Sofá moderno y confortable para sala de estar.', 450.00, 5, 3, NULL, TRUE),
('Balón de fútbol Adidas', 'Balón oficial para partidos y entrenamiento.', 35.00, 40, 4, 4, TRUE);

