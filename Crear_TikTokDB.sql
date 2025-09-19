-- Script de creación y carga de datos

-- Crear la base de datos TikTokDB
CREATE DATABASE TikTokDB;
USE TikTokDB;

-- Creación de tablas de la base de datos

-- Tabla usuarios
CREATE TABLE usuarios (
	id_usuario INT AUTO_INCREMENT PRIMARY KEY, -- el número de id aumenta de 1 en 1
    nombre_usuario VARCHAR(50) NOT NULL,
    correo VARCHAR(100) UNIQUE NOT NULL,
    fecha_registro DATE NOT NULL, -- este parámetro es específico para introducir fechas
    pais VARCHAR(50)
);

-- Tabla vídeos
CREATE TABLE  videos (
id_video INT AUTO_INCREMENT PRIMARY KEY,
id_usuario INT NOT NULL, -- especificamos id_usuario para luego especificar la relación entre las dos tablas más abajo
título VARCHAR(100) NOT NULL,
descripcion TEXT,
fecha_publicacion DATE NOT NULL,
duracion_segundos INT NOT NULL,
FOREIGN KEY (id_usuario) REFERENCES usuarios(id_usuario) -- FOREIGN KEY  indica cual es el parámetro que hay en comúm entre las dos tablas y REFERENCES indica con que tabla hay la relación
);

-- Crear tabla comentarios
CREATE TABLE  comentarios (
	id_comentarios INT AUTO_INCREMENT PRIMARY KEY,
	id_video INT NOT NULL,
	id_usuario INT NOT NULL,
    texto TEXT NOT NULL,
    fecha_comentario DATE NOT NULL,
    FOREIGN KEY (id_video) REFERENCES videos(id_video),
	FOREIGN KEY (id_usuario) REFERENCES usuarios(id_usuario)
);

-- Tabla de likes
CREATE TABLE likes (
	id_like INT AUTO_INCREMENT PRIMARY KEY,
    id_video INT NOT NULL,
    id_usuario INT NOT NULL,
    fecha_like DATE NOT NULL,
	FOREIGN KEY (id_video) REFERENCES videos(id_video),
	FOREIGN KEY (id_usuario) REFERENCES usuarios(id_usuario)
    );
    
-- Tabla seguidores
CREATE TABLE seguidores(
id_seguidor INT AUTO_INCREMENT PRIMARY KEY,
id_usuario_seguidor INT NOT NULL,
id_usuario_seguido INT NOT NULL,
fecha_seguimiento DATE NOT NULL,
FOREIGN KEY (id_usuario_seguidor) REFERENCES usuarios(id_usuario),
FOREIGN KEY (id_usuario_seguido) REFERENCES usuarios(id_usuario),
CONSTRAINT check_seguirse CHECK (id_usuario_seguidor <> id_usuario_seguido) -- Una persona no puede seguirse a sí misma, comparando los campos de usuario_seguidor y usuario_seguido
);


