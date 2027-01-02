CREATE DATABASE IF NOT EXISTS Universidad;
USE Universidad;

-- Tabla: materia
CREATE TABLE materia (
    id INTEGER AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(40) NOT NULL,
    creditos INTEGER NOT NULL,
    horario VARCHAR(40) NOT NULL
);

-- Tabla: estudiante
CREATE TABLE estudiante (
    id INTEGER AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(40) NOT NULL,
    apellido VARCHAR(40) NOT NULL,
    email VARCHAR(40) UNIQUE NOT NULL,
    creditos INTEGER NOT NULL,
    semestre INTEGER NOT NULL,
    promedio INTEGER NOT NULL
);

-- Tabla: materia_estudiante
CREATE TABLE materia_estudiante (
    id_materia INTEGER NOT NULL,
    id_estudiante INTEGER NOT NULL,
    PRIMARY KEY (id_materia, id_estudiante),
    FOREIGN KEY (id_materia) REFERENCES materia(id) ON DELETE CASCADE,
    FOREIGN KEY (id_estudiante) REFERENCES estudiante(id) ON DELETE CASCADE
);

-- Tabla: profesor
CREATE TABLE profesor (
    id INTEGER AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(40) NOT NULL,
    apellido VARCHAR(40) NOT NULL,
    telefono VARCHAR(15),
    email VARCHAR(40) UNIQUE NOT NULL,
    jornada VARCHAR(40) NOT NULL,
    salario INTEGER NOT NULL
);

-- Tabla: materia_profesor
CREATE TABLE materia_profesor (
    id_materia INTEGER NOT NULL,
    id_profesor INTEGER NOT NULL,
    PRIMARY KEY (id_materia, id_profesor),
    FOREIGN KEY (id_materia) REFERENCES materia(id) ON DELETE CASCADE,
    FOREIGN KEY (id_profesor) REFERENCES profesor(id) ON DELETE CASCADE
);

-- Tabla: profesor_estudiante
CREATE TABLE profesor_estudiante (
    id_profesor INTEGER NOT NULL,
    id_estudiante INTEGER NOT NULL,
    PRIMARY KEY (id_profesor, id_estudiante),
    FOREIGN KEY (id_profesor) REFERENCES profesor(id) ON DELETE CASCADE,
    FOREIGN KEY (id_estudiante) REFERENCES estudiante(id) ON DELETE CASCADE
);

-- Tabla: carrera
CREATE TABLE carrera (
    id INTEGER AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(40) NOT NULL,
    duracion_anios INTEGER NOT NULL,
    creditos INTEGER NOT NULL,
    id_facultad INTEGER NOT NULL,
    FOREIGN KEY (id_facultad) REFERENCES facultad(id) ON DELETE CASCADE
);

-- Tabla: estudiante_carrera
CREATE TABLE estudiante_carrera (
    id_estudiante INTEGER NOT NULL,
    id_carrera INTEGER NOT NULL,
    PRIMARY KEY (id_estudiante, id_carrera),
    FOREIGN KEY (id_estudiante) REFERENCES estudiante(id) ON DELETE CASCADE,
    FOREIGN KEY (id_carrera) REFERENCES carrera(id) ON DELETE CASCADE
);

-- Tabla: facultad
CREATE TABLE facultad (
    id INTEGER AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(40) NOT NULL,
    direccion VARCHAR(100) NOT NULL
);

-- Tabla: estudiante_facultad
CREATE TABLE estudiante_facultad (
    id_estudiante INTEGER NOT NULL,
    id_facultad INTEGER NOT NULL,
    PRIMARY KEY (id_estudiante, id_facultad),
    FOREIGN KEY (id_estudiante) REFERENCES estudiante(id) ON DELETE CASCADE,
    FOREIGN KEY (id_facultad) REFERENCES facultad(id) ON DELETE CASCADE
);

-- Tabla: decano
CREATE TABLE decano (
    id INTEGER AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(40) NOT NULL,
    apellido VARCHAR(40) NOT NULL,
    telefono VARCHAR(15),
    email VARCHAR(40) UNIQUE NOT NULL,
    salario INTEGER NOT NULL,
    id_facultad INTEGER NOT NULL,
    FOREIGN KEY (id_facultad) REFERENCES facultad(id) ON DELETE CASCADE
);

-- Tabla: profesor_facultad
CREATE TABLE profesor_facultad (
    id_profesor INTEGER NOT NULL,
    id_facultad INTEGER NOT NULL,
    PRIMARY KEY (id_profesor, id_facultad),
    FOREIGN KEY (id_profesor) REFERENCES profesor(id) ON DELETE CASCADE,
    FOREIGN KEY (id_facultad) REFERENCES facultad(id) ON DELETE CASCADE
);
