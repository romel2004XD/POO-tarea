-- Eliminar en orden inverso por las dependencias
DROP TABLE IF EXISTS Citas;
DROP TABLE IF EXISTS Pacientes;
DROP TABLE IF EXISTS Medicos;
DROP TABLE IF EXISTS Usuarios;
GO

-- Si la base de datos ya existe y quieres empezar fresco
-- DROP DATABASE IF EXISTS MedicSV;
-- CREATE DATABASE MedicSV;
-- USE MedicSV;

-- PRIMERO crear la tabla Medicos que falta
CREATE TABLE Medicos (
	ID_Doctor INT PRIMARY KEY IDENTITY (1,1),
	Nombre VARCHAR(100) not null,
	Apellidos VARCHAR (50) not null,
	Cargo VARCHAR (50),
	Salario DECIMAL (10,2),
	Correo VARCHAR(50) unique not null,
	Telefono VARCHAR(15) not null
);
GO

-- SEGUNDO crear Pacientes
CREATE TABLE Pacientes (
	ID_paciente INT PRIMARY KEY IDENTITY (1,1),
	Nombre VARCHAR(100) not null,
	Apellidos VARCHAR(100) NOT NULL,
	Descripcion TEXT Not null,
	Correo Varchar (50) unique not null,
    Telefono Varchar (15) not null
);
GO

-- TERCERO crear Usuarios
CREATE TABLE Usuarios (
    ID_Usuario INT PRIMARY KEY IDENTITY(1,1),
    Nombre VARCHAR(100) NOT NULL,
    Apellidos VARCHAR(100) NOT NULL,
    Correo VARCHAR(100) NOT NULL UNIQUE,
    Contraseña VARCHAR(100) NOT NULL,
    Rol VARCHAR(20) NOT NULL -- 'Doctor' o 'Paciente'
);
GO

-- CUARTO agregar ID_Usuario a Medicos y Pacientes
ALTER TABLE Medicos
ADD ID_Usuario INT;

ALTER TABLE Pacientes
ADD ID_Usuario INT;
GO

-- QUINTO crear Citas (después de Medicos y Pacientes)
CREATE TABLE Citas (
	ID_Cita INT PRIMARY KEY IDENTITY (1,1),
	ID_paciente INT not null,
	ID_Doctor INT not null,
	fechaCita DATE  
);
GO

-- SEXTO agregar todas las Foreign Keys
ALTER TABLE Medicos
ADD CONSTRAINT FK_Medicos_Usuario
FOREIGN KEY (ID_Usuario) REFERENCES Usuarios(ID_Usuario);

ALTER TABLE Pacientes
ADD CONSTRAINT FK_Pacientes_Usuario
FOREIGN KEY (ID_Usuario) REFERENCES Usuarios(ID_Usuario);

ALTER TABLE Citas
ADD CONSTRAINT FK_Citas_Doctor
FOREIGN KEY (ID_Doctor) REFERENCES Medicos(ID_Doctor);

ALTER TABLE Citas
ADD CONSTRAINT FK_Citas_Paciente
FOREIGN KEY (ID_Paciente) REFERENCES Pacientes(ID_Paciente);
GO

-- Verificar que todo se creó
SELECT 'Medicos' as Tabla, COUNT(*) as Registros FROM Medicos
UNION ALL
SELECT 'Pacientes', COUNT(*) FROM Pacientes
UNION ALL  
SELECT 'Usuarios', COUNT(*) FROM Usuarios
UNION ALL
SELECT 'Citas', COUNT(*) FROM Citas;