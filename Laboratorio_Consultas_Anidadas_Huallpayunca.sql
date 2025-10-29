-- =============================================
-- Laboratorio: Consultas Anidadas
-- Asignatura: Modelado de Base de Datos
-- Estudiante: Huallpayunca Ayma Ruth Pilar
-- Semestre: 2025-I
-- =============================================

-- 1. Crear Base de Datos
CREATE DATABASE BD_Empresa;
GO
USE BD_Empresa;
GO

-- 2. Creación de tablas
CREATE TABLE Departamentos (
    id_departamento INT PRIMARY KEY IDENTITY(1,1),
    nombre VARCHAR(50)
);

CREATE TABLE Empleados (
    id_empleado INT PRIMARY KEY IDENTITY(1,1),
    nombre VARCHAR(50),
    salario DECIMAL(10,2),
    id_departamento INT,
    FOREIGN KEY (id_departamento) REFERENCES Departamentos(id_departamento)
);

CREATE TABLE Proyectos (
    id_proyecto INT PRIMARY KEY IDENTITY(1,1),
    nombre VARCHAR(50),
    id_departamento INT,
    presupuesto DECIMAL(10,2),
    FOREIGN KEY (id_departamento) REFERENCES Departamentos(id_departamento)
);

-- 3. Inserción de datos
INSERT INTO Departamentos (nombre) VALUES ('Recursos Humanos'), ('Ventas'), ('TI');

INSERT INTO Empleados (nombre, salario, id_departamento) VALUES
('Ana', 2500, 1),
('Luis', 3500, 2),
('Carmen', 4000, 2),
('Pedro', 3000, 3),
('Lucía', 4500, 3);

INSERT INTO Proyectos (nombre, id_departamento, presupuesto) VALUES
('Implementación ERP', 3, 20000),
('Campaña Ventas 2025', 2, 15000),
('Capacitación RH', 1, 8000);

-- 4. Consultas Anidadas

-- a) Subconsulta con IN
SELECT nombre, salario
FROM Empleados
WHERE id_departamento IN (
    SELECT id_departamento
    FROM Proyectos
    WHERE presupuesto > 10000
);

-- b) Subconsulta con NOT IN
SELECT nombre
FROM Empleados
WHERE id_departamento NOT IN (
    SELECT DISTINCT id_departamento FROM Proyectos
);

-- c) Subconsulta con EXISTS
SELECT d.nombre
FROM Departamentos d
WHERE EXISTS (
    SELECT 1 FROM Empleados e
    WHERE e.id_departamento = d.id_departamento
    AND e.salario > 4000
);

-- d) Subconsulta con ANY (SOME)
SELECT nombre, salario
FROM Empleados
WHERE salario > ANY (
    SELECT salario FROM Empleados WHERE id_departamento = 2
);

-- e) Subconsulta con ALL
SELECT nombre, salario
FROM Empleados
WHERE salario > ALL (
    SELECT salario FROM Empleados WHERE id_departamento = 1
);

-- f) Subconsulta correlacionada
SELECT e.nombre, e.salario, d.nombre AS Departamento
FROM Empleados e
JOIN Departamentos d ON e.id_departamento = d.id_departamento
WHERE e.salario > (
    SELECT AVG(salario)
    FROM Empleados e2
    WHERE e2.id_departamento = e.id_departamento
);

-- =============================================
-- Fin del Laboratorio
-- =============================================
