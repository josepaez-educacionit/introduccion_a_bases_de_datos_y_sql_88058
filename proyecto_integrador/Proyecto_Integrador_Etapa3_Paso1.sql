Use laboratorio;

show tables;

-- Crear la tabla Articulos para registrar productos específicos y sus precios
CREATE TABLE Articulos (
    ID INT AUTO_INCREMENT PRIMARY KEY, -- Identificador único del artículo
    Nombre VARCHAR(100) NOT NULL, -- Nombre descriptivo del artículo
    Precio DECIMAL(10, 2) NOT NULL -- Precio del artículo con dos decimales
);


#Prompt: ¿Podrías detectar errores en esta sentencia y sugerir alguna  optimización?
/*
CREATE TABLE IF EXISTS CATEGORIA ( 
CategoriaID INT NOT NULL, 
Nombre VARCHAR(50) NOT NULL, 
Descripcion VARCHAR(255), 
PRIMARY KEY (CategoriaID) );
*/

drop table CATEGORIA;

CREATE TABLE IF NOT EXISTS CATEGORIA ( 
    CategoriaID INT AUTO_INCREMENT, 
    Nombre VARCHAR(50) NOT NULL, 
    Descripcion VARCHAR(150), 
    PRIMARY KEY (CategoriaID),
    INDEX idx_nombre (Nombre)
) ;

desc CATEGORIA;

# C
/*
Prompt: ¿Podrías generar un script para cargar 10 registros para una empresa de tecnología en la tabla categoría?
*/

INSERT INTO CATEGORIA (Nombre, Descripcion) VALUES
('Hardware', 'Componentes físicos de computadoras y dispositivos electrónicos'),
('Software', 'Programas, aplicaciones y sistemas operativos'),
('Redes', 'Equipos y servicios relacionados con conectividad y redes'),
('Ciberseguridad', 'Soluciones de seguridad informática y protección de datos'),
('Cloud Computing', 'Servicios en la nube y almacenamiento remoto'),
('Inteligencia Artificial', 'Desarrollo y aplicaciones de IA y machine learning'),
('Big Data', 'Análisis y procesamiento de grandes volúmenes de datos'),
('IoT', 'Dispositivos conectados y soluciones de Internet de las cosas'),
('Desarrollo Web', 'Tecnologías y herramientas para creación de sitios web'),
('Soporte Técnico', 'Servicios de mantenimiento y asistencia técnica');

/*
Crear un prompt para que la IA genere el código para modificar la tabla ARTICULOS  
agregando un campo Categoria que se relacione con la tabla creada y que tenga por defecto 
el valor 1.

#Prompt ¿Podrías generar el código para Modificar la tabla ARTICULOS  para agregar un campo Categoría que se relacione con la 
tabla creada y que tenga por defecto el valor 1.?

CREATE TABLE Articulos (
    ID INT AUTO_INCREMENT PRIMARY KEY, -- Identificador único del artículo
    Nombre VARCHAR(100) NOT NULL, -- Nombre descriptivo del artículo
    Precio DECIMAL(10, 2) NOT NULL -- Precio del artículo con dos decimales
);

*/

ALTER TABLE Articulos
ADD COLUMN CategoriaID INT NOT NULL DEFAULT 1,
ADD CONSTRAINT fk_articulos_categoria
FOREIGN KEY (CategoriaID)
REFERENCES CATEGORIA(CategoriaID);


select * from Articulos;
select * from Categoria;