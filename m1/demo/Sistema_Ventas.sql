-- =====================================================================
-- SISTEMA DE VENTAS - Base de datos MySQL
-- Requiere MySQL 8.0.16 o superior (CHECK activos y DEFAULT (CURRENT_DATE))
--
-- ADVERTENCIA: la siguiente ejecución BORRA la base "sistema_ventas"
-- si ya existe, con todos sus datos.
--
-- Ejecución:  mysql -u usuario -p < sistema_ventas.sql
--
-- MODELO ENTIDAD-RELACIÓN
--   categoria  1 --< N  producto        1 --< N  detalle_pedido
--   pedido     1 --< N  detalle_pedido
--   cliente    1 --< N  pedido
--   vendedor   1 --< N  pedido          (opcional: id_vendedor NULL)
--   pedido    M >--< N  producto        (resuelta con detalle_pedido)
--
-- NOTA: MySQL siempre llama PRIMARY a la clave primaria; los nombres
-- pk_* se declaran por convención, pero el motor no los conserva.
-- =====================================================================

SET NAMES utf8mb4;

DROP DATABASE IF EXISTS sistema_ventas;
CREATE DATABASE sistema_ventas
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;
USE sistema_ventas;

-- ---------------------------------------------------------------------
-- 1. TABLAS
-- ---------------------------------------------------------------------
CREATE TABLE categoria (
  id_categoria      INT UNSIGNED  NOT NULL AUTO_INCREMENT,
  nombre_categoria  VARCHAR(100)  NOT NULL,
  descripcion       VARCHAR(255)  NULL,

  CONSTRAINT pk_categoria PRIMARY KEY (id_categoria),
  CONSTRAINT uq_categoria_nombre UNIQUE (nombre_categoria)
) ENGINE=InnoDB;

CREATE TABLE producto (
  id_producto       INT UNSIGNED   NOT NULL AUTO_INCREMENT,
  id_categoria      INT UNSIGNED   NOT NULL,
  nombre_producto   VARCHAR(150)   NOT NULL,
  descripcion       TEXT           NULL,
  precio_unitario   DECIMAL(10,2)  NOT NULL,
  stock_disponible  INT UNSIGNED   NOT NULL DEFAULT 0,
  activo            TINYINT(1)     NOT NULL DEFAULT 1,

  CONSTRAINT pk_producto PRIMARY KEY (id_producto),
  CONSTRAINT fk_producto_categoria
    FOREIGN KEY (id_categoria) REFERENCES categoria (id_categoria)
    ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT ck_producto_precio CHECK (precio_unitario > 0),
  CONSTRAINT ck_producto_activo CHECK (activo IN (0, 1)),

  INDEX idx_producto_activo (activo),
  INDEX idx_producto_nombre (nombre_producto)
) ENGINE=InnoDB;

CREATE TABLE cliente (
  id_cliente      INT UNSIGNED  NOT NULL AUTO_INCREMENT,
  nombre          VARCHAR(100)  NOT NULL,           -- o razón social
  apellido        VARCHAR(100)  NULL,               -- solo personas físicas
  email           VARCHAR(150)  NOT NULL,
  telefono        VARCHAR(20)   NULL,
  direccion       VARCHAR(255)  NULL,
  tipo_cliente    ENUM('persona','empresa') NOT NULL DEFAULT 'persona',
  fecha_registro  DATE          NOT NULL DEFAULT (CURRENT_DATE),

  CONSTRAINT pk_cliente PRIMARY KEY (id_cliente),
  CONSTRAINT uq_cliente_email UNIQUE (email),

  INDEX idx_cliente_tipo (tipo_cliente),
  INDEX idx_cliente_apellido_nombre (apellido, nombre)
) ENGINE=InnoDB;

CREATE TABLE vendedor (
  id_vendedor          INT UNSIGNED  NOT NULL AUTO_INCREMENT,
  nombre               VARCHAR(100)  NOT NULL,
  apellido             VARCHAR(100)  NOT NULL,
  email                VARCHAR(150)  NOT NULL,
  telefono             VARCHAR(20)   NULL,
  comision_porcentaje  DECIMAL(5,2)  NOT NULL DEFAULT 5.00,
  activo               TINYINT(1)    NOT NULL DEFAULT 1,

  CONSTRAINT pk_vendedor PRIMARY KEY (id_vendedor),
  CONSTRAINT uq_vendedor_email UNIQUE (email),
  CONSTRAINT ck_vendedor_comision CHECK (comision_porcentaje BETWEEN 0 AND 100),
  CONSTRAINT ck_vendedor_activo CHECK (activo IN (0, 1))
) ENGINE=InnoDB;

CREATE TABLE pedido (
  id_pedido      INT UNSIGNED  NOT NULL AUTO_INCREMENT,
  id_cliente     INT UNSIGNED  NOT NULL,
  id_vendedor    INT UNSIGNED  NULL,
  fecha_pedido   DATETIME      NOT NULL DEFAULT CURRENT_TIMESTAMP,
  fecha_entrega  DATE          NULL,                -- estimada o real
  estado         ENUM('pendiente','procesando','entregado','cancelado')
                               NOT NULL DEFAULT 'pendiente',
  observaciones  TEXT          NULL,

  CONSTRAINT pk_pedido PRIMARY KEY (id_pedido),
  CONSTRAINT fk_pedido_cliente
    FOREIGN KEY (id_cliente) REFERENCES cliente (id_cliente)
    ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT fk_pedido_vendedor
    FOREIGN KEY (id_vendedor) REFERENCES vendedor (id_vendedor)
    ON DELETE SET NULL ON UPDATE RESTRICT,

  INDEX idx_pedido_fecha (fecha_pedido),
  INDEX idx_pedido_estado (estado),
  -- Historial de un cliente ordenado por fecha; sirve también a la FK
  INDEX idx_pedido_cliente_fecha (id_cliente, fecha_pedido)
) ENGINE=InnoDB;

CREATE TABLE detalle_pedido (
  id_pedido        INT UNSIGNED   NOT NULL,
  id_producto      INT UNSIGNED   NOT NULL,
  cantidad         INT UNSIGNED   NOT NULL,
  precio_unitario  DECIMAL(10,2)  NOT NULL,         -- precio histórico
  subtotal         DECIMAL(20,2)  AS (cantidad * precio_unitario) STORED,

  CONSTRAINT pk_detalle_pedido PRIMARY KEY (id_pedido, id_producto),
  CONSTRAINT fk_detalle_pedido
    FOREIGN KEY (id_pedido) REFERENCES pedido (id_pedido)
    ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT fk_detalle_producto
    FOREIGN KEY (id_producto) REFERENCES producto (id_producto)
    ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT ck_detalle_cantidad CHECK (cantidad > 0),
  CONSTRAINT ck_detalle_precio CHECK (precio_unitario > 0)
) ENGINE=InnoDB;

-- ---------------------------------------------------------------------
-- 2. DATOS DE PRUEBA
-- ---------------------------------------------------------------------
START TRANSACTION;

INSERT INTO categoria (nombre_categoria, descripcion) VALUES
  ('Electrónica', 'Dispositivos y componentes electrónicos'),
  ('Ropa',        'Vestimenta y accesorios de moda'),
  ('Alimentos',   'Productos alimenticios y bebidas');

INSERT INTO producto (id_categoria, nombre_producto, precio_unitario, stock_disponible) VALUES
  (1, 'Laptop 15 pulgadas', 850.00,  50),
  (1, 'Mouse inalámbrico',   25.00, 200),
  (2, 'Remera de algodón',   18.50, 300);

INSERT INTO cliente (nombre, apellido, email, tipo_cliente) VALUES
  ('Juan',        'García', 'juan.garcia@email.com',  'persona'),
  ('María',       'López',  'maria.lopez@email.com',  'persona'),
  ('TechCorp SA', NULL,     'contacto@techcorp.com',  'empresa');

INSERT INTO vendedor (nombre, apellido, email, comision_porcentaje) VALUES
  ('Carlos', 'Mendoza', 'cmendoza@empresa.com', 7.50),
  ('Ana',    'Torres',  'atorres@empresa.com',  6.00);

INSERT INTO pedido (id_cliente, id_vendedor, estado) VALUES
  (1, 1, 'pendiente');

INSERT INTO detalle_pedido (id_pedido, id_producto, cantidad, precio_unitario) VALUES
  (1, 1, 1, 850.00),
  (1, 2, 2,  25.00);

COMMIT;

-- ---------------------------------------------------------------------
-- 3. CONSULTAS DE VERIFICACIÓN
-- ---------------------------------------------------------------------
-- Consulta 1: pedidos con datos del cliente y vendedor
SELECT
  p.id_pedido,
  CONCAT(c.nombre, ' ', IFNULL(c.apellido, '')) AS cliente,
  CONCAT(v.nombre, ' ', v.apellido)             AS vendedor,
  p.fecha_pedido,
  p.estado
FROM pedido p
INNER JOIN cliente  c ON p.id_cliente  = c.id_cliente
LEFT  JOIN vendedor v ON p.id_vendedor = v.id_vendedor
ORDER BY p.fecha_pedido DESC;

-- Consulta 2: detalle completo de un pedido
SELECT
  dp.id_pedido,
  pr.nombre_producto,
  dp.cantidad,
  dp.precio_unitario,
  dp.subtotal
FROM detalle_pedido dp
INNER JOIN producto pr ON dp.id_producto = pr.id_producto
WHERE dp.id_pedido = 1;

-- Consulta 3: total de ventas por vendedor (excluye cancelados)
SELECT
  CONCAT(v.nombre, ' ', v.apellido) AS vendedor,
  COUNT(DISTINCT p.id_pedido)       AS total_pedidos,
  SUM(dp.subtotal)                  AS total_ventas
FROM vendedor v
INNER JOIN pedido p          ON v.id_vendedor = p.id_vendedor
INNER JOIN detalle_pedido dp ON p.id_pedido   = dp.id_pedido
WHERE p.estado <> 'cancelado'
GROUP BY v.id_vendedor
ORDER BY total_ventas DESC;
