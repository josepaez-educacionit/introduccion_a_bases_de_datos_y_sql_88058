CREATE TABLE IF NOT EXISTS `Categoria` (
	`id_categoria` int AUTO_INCREMENT NOT NULL UNIQUE,
	`nombre_categoria` varchar(100) NOT NULL UNIQUE,
	`descripcion` varchar(255),
	PRIMARY KEY (`id_categoria`)
);
CREATE TABLE IF NOT EXISTS `Producto` (
	`id_producto` int AUTO_INCREMENT NOT NULL UNIQUE,
	`id_categoria` int NOT NULL,
	`nombre_producto` varchar(150) NOT NULL UNIQUE,
	`descripcion` text,
	`precio_unitario` decimal(10,2) NOT NULL,
	`stock_disponible` int NOT NULL DEFAULT 0,
	`activo` tinyint NOT NULL DEFAULT 1,
	PRIMARY KEY (`id_producto`)
);
ALTER TABLE `Producto` ADD CONSTRAINT `Producto_fk1` FOREIGN KEY (`id_categoria`) REFERENCES `Categoria`(`id_categoria`);