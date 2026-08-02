-- CREAR BASE DE DATOS
CREATE DATABASE UniversidadMatricula;
GO

-- USAR BASE DE DATOS
USE UniversidadMatricula;
GO

-- CREAR TABLA CARRERA
CREATE TABLE Carrera (
    IdCarrera INT PRIMARY KEY,
    NombreCarrera VARCHAR(100),
    Facultad VARCHAR(100),
    DuracionAnios TINYINT
);
GO

-- CREAR TABLA ESTUDIANTE
CREATE TABLE Estudiante (
    IdEstudiante INT PRIMARY KEY,
    Identificacion VARCHAR(20),
    Nombre VARCHAR(50),
    PrimerApellido VARCHAR(50),
    SegundoApellido VARCHAR(50),
    FechaNacimiento DATE,
    Correo VARCHAR(120),
    Telefono VARCHAR(20),
    FechaIngreso DATE,
    IdCarrera INT
);
GO

-- CREAR TABLA PROFESOR
CREATE TABLE Profesor (
    IdProfesor INT PRIMARY KEY,
    Identificacion VARCHAR(20),
    Nombre VARCHAR(50),
    PrimerApellido VARCHAR(50),
    SegundoApellido VARCHAR(50),
    Correo VARCHAR(100),
    Especialidad VARCHAR(100),
    Salario DECIMAL(10,2)
);
GO

-- CREAR TABLA CURSO
CREATE TABLE Curso (
    IdCurso INT PRIMARY KEY,
    CodigoCurso VARCHAR(15),
    NombreCurso VARCHAR(100),
    Creditos TINYINT,
    Costo DECIMAL(10,2),
    CupoMaximo SMALLINT,
    IdCarrera INT,
    IdProfesor INT
);
GO

-- CREAR TABLA PERIODO ACADEMICO
CREATE TABLE PeriodoAcademico (
    IdPeriodo INT PRIMARY KEY,
    NombrePeriodo VARCHAR(50),
    FechaInicio DATE,
    FechaFin DATE,
    FechaInicioMatricula DATE,
    FechaFinMatricula DATE
);
GO

-- CREAR TABLA MATRICULA
CREATE TABLE Matricula (
    IdMatricula INT PRIMARY KEY,
    IdEstudiante INT,
    IdPeriodo INT,
    FechaMatricula DATETIME,
    Estado VARCHAR(20),
    Descuento DECIMAL(10,2),
    Observaciones VARCHAR(250)
);
GO

-- CREAR TABLA DETALLE MATRICULA
CREATE TABLE DetalleMatricula (
    IdDetalle INT PRIMARY KEY,
    IdMatricula INT,
    IdCurso INT,
    NotaFinal DECIMAL(5,2),
    EstadoCurso VARCHAR(20)
);
GO

-- INSERTAR CARRERAS
INSERT INTO Carrera
VALUES
(1, 'Ingeniería en Sistemas', 'Ingeniería', 4),
(2, 'Administración de Empresas', 'Ciencias Económicas', 4),
(3, 'Contabilidad', 'Ciencias Económicas', 4),
(4, 'Ingeniería Industrial', 'Ingeniería', 4),
(5, 'Derecho', 'Ciencias Sociales', 5),
(6, 'Turismo', 'Hospitalidad', 4),
(7, 'Psicología', 'Ciencias Sociales', 5),
(8, 'Enfermería', 'Ciencias de la Salud', 4),
(9, 'Medicina', 'Ciencias de la Salud', 6),
(10, 'Mercadeo', 'Ciencias Económicas', 4),
(11, 'Recursos Humanos', 'Ciencias Económicas', 4),
(12, 'Ingeniería Civil', 'Ingeniería', 5),
(13, 'Arquitectura', 'Ingeniería', 5),
(14, 'Educación', 'Educación', 4),
(15, 'Diseño Gráfico', 'Arte y Diseño', 4),
(16, 'Economía', 'Ciencias Económicas', 4),
(17, 'Farmacia', 'Ciencias de la Salud', 5),
(18, 'Nutrición', 'Ciencias de la Salud', 4),
(19, 'Periodismo', 'Comunicación', 4),
(20, 'Comercio Internacional', 'Ciencias Económicas', 4);
GO

-- INSERTAR ESTUDIANTES
INSERT INTO Estudiante
VALUES
(1, '1-0101-0101', 'Andrea', 'Molina', 'Rojas', '2002-03-15', 'andrea@email.com', '8888-1001', '2025-01-13', 1),
(2, '1-0202-0202', 'Kevin', 'Sánchez', 'Vargas', '2001-07-20', 'kevin@email.com', '8888-1002', '2024-05-06', 1),
(3, '2-0303-0303', 'Daniela', 'Pérez', 'Solís', '2003-11-02', 'daniela@email.com', NULL, '2025-09-01', 2),
(4, '2-0404-0404', 'Bryan', 'Jiménez', 'Castro', '2000-01-28', 'bryan@email.com', '8888-1004', '2023-01-16', 3),
(5, '3-0505-0505', 'Valeria', 'Araya', 'Mora', '2002-05-09', 'valeria@email.com', '8888-1005', '2024-01-15', 4),
(6, '3-0606-0606', 'Steven', 'Gómez', NULL, '1999-12-18', 'steven@email.com', NULL, '2022-09-05', 5),
(7, '4-0707-0707', 'Camila', 'Rojas', 'León', '2004-08-30', 'camila@email.com', '8888-1007', '2026-01-12', 6),
(8, '4-0808-0808', 'Miguel', 'Vargas', 'Quesada', '2001-10-11', 'miguel@email.com', '8888-1008', '2024-05-06', 7),
(9, '5-0909-0909', 'Natalia', 'Solano', 'Ruiz', '2003-06-25', 'natalia@email.com', '8888-1009', '2025-01-13', 8),
(10, '5-1010-1010', 'Emilio', 'Castro', 'Vega', '2000-09-14', 'emilio@email.com', NULL, '2023-09-04', 9),
(11, '6-1111-1111', 'Paula', 'Quesada', 'Méndez', '2002-02-07', 'paula@email.com', '8888-1011', '2024-01-15', 10),
(12, '6-1212-1212', 'Ricardo', 'López', 'Campos', '1998-04-22', 'ricardo@email.com', '8888-1012', '2021-05-03', 11),
(13, '7-1313-1313', 'Sofía', 'Fernández', 'Alfaro', '2003-12-01', 'sofia@email.com', '8888-1013', '2025-09-01', 12),
(14, '7-1414-1414', 'Jorge', 'Ramírez', 'Soto', '2001-03-19', 'jorge@email.com', NULL, '2024-05-06', 13),
(15, '8-1515-1515', 'Lucía', 'Mora', 'Chaves', '2004-07-23', 'lucia@email.com', '8888-1015', '2026-01-12', 14),
(16, '8-1616-1616', 'Gabriel', 'Alvarado', 'Rojas', '2002-10-05', 'gabriel@email.com', '8888-1016', '2025-01-13', 15),
(17, '9-1717-1717', 'Mariana', 'Vega', 'Solano', '2000-06-28', 'mariana@email.com', '8888-1017', '2023-01-16', 16),
(18, '9-1818-1818', 'Diego', 'Campos', 'Pérez', '2001-01-17', 'diego@email.com', NULL, '2024-01-15', 17),
(19, '1-1919-1919', 'Fernanda', 'León', 'Mata', '2003-09-21', 'fernanda@email.com', '8888-1019', '2025-09-01', 18),
(20, '1-2020-2020', 'Carlos', 'Ruiz', 'Arias', '1999-11-11', 'carlos@email.com', '8888-1020', '2022-09-05', 19);
GO

-- INSERTAR PROFESORES
INSERT INTO Profesor
VALUES
(1, '1-1111-1111', 'Carlos', 'Ramírez', 'Soto', 'carlos@universidad.cr', 'Bases de Datos', 1250000),
(2, '1-2222-2222', 'María', 'Fernández', 'López', 'maria@universidad.cr', 'Programación', 1300000),
(3, '2-3333-3333', 'José', 'Mora', 'Vargas', 'jose@universidad.cr', 'Finanzas', 1180000),
(4, '3-4444-4444', 'Ana', 'Castro', 'Rojas', 'ana@universidad.cr', 'Contabilidad', 1200000),
(5, '4-5555-5555', 'Luis', 'Gómez', NULL, 'luis@universidad.cr', 'Producción', 1275000),
(6, '5-6666-6666', 'Sofía', 'Alvarado', 'Jiménez', 'sofia@universidad.cr', 'Derecho Civil', 1350000),
(7, '6-7777-7777', 'Diego', 'Chaves', 'Araya', 'diego@universidad.cr', 'Mercadeo', 1100000),
(8, '7-8888-8888', 'Laura', 'Vega', 'Solano', 'laura@universidad.cr', 'Matemática', 1220000),
(9, '8-9999-9999', 'Pedro', 'Méndez', 'Rojas', 'pedro@universidad.cr', 'Psicología', 1290000),
(10, '1-1010-1010', 'Mónica', 'Ruiz', 'Vargas', 'monica@universidad.cr', 'Enfermería', 1320000),
(11, '2-1111-1111', 'Andrés', 'Solano', 'Mora', 'andres@universidad.cr', 'Medicina', 1800000),
(12, '3-1212-1212', 'Patricia', 'Jiménez', 'Castro', 'patricia@universidad.cr', 'Recursos Humanos', 1190000),
(13, '4-1313-1313', 'Roberto', 'Quesada', 'León', 'roberto@universidad.cr', 'Ingeniería Civil', 1400000),
(14, '5-1414-1414', 'Karla', 'Pérez', 'Soto', 'karla@universidad.cr', 'Arquitectura', 1380000),
(15, '6-1515-1515', 'Fernando', 'Arias', 'Campos', 'fernando@universidad.cr', 'Educación', 1150000),
(16, '7-1616-1616', 'Gabriela', 'Mata', 'Vega', 'gabriela@universidad.cr', 'Diseño Gráfico', 1170000),
(17, '8-1717-1717', 'Esteban', 'Rojas', 'Alfaro', 'esteban@universidad.cr', 'Economía', 1280000),
(18, '9-1818-1818', 'Daniel', 'Campos', 'Solís', 'daniel@universidad.cr', 'Farmacia', 1450000),
(19, '1-1919-1919', 'Silvia', 'León', 'Chaves', 'silvia@universidad.cr', 'Nutrición', 1260000),
(20, '2-2020-2020', 'Mauricio', 'Vargas', 'Ruiz', 'mauricio@universidad.cr', 'Periodismo', 1160000);
GO

-- INSERTAR CURSOS
INSERT INTO Curso
VALUES
(1, 'SIS-101', 'Introducción a la Programación', 4, 145000, 30, 1, 2),
(2, 'SIS-201', 'Bases de Datos I', 4, 160000, 25, 1, 1),
(3, 'ADM-101', 'Fundamentos de Administración', 3, 130000, 35, 2, 7),
(4, 'CON-101', 'Contabilidad I', 4, 145000, 30, 3, 4),
(5, 'IND-101', 'Procesos Industriales', 4, 150000, 30, 4, 5),
(6, 'DER-101', 'Introducción al Derecho', 3, 140000, 35, 5, 6),
(7, 'TUR-101', 'Fundamentos de Turismo', 3, 125000, 30, 6, NULL),
(8, 'PSI-101', 'Psicología General', 4, 150000, 25, 7, 9),
(9, 'ENF-101', 'Fundamentos de Enfermería', 4, 165000, 25, 8, 10),
(10, 'MED-101', 'Anatomía Humana', 5, 190000, 20, 9, 11),
(11, 'MER-101', 'Principios de Mercadeo', 3, 135000, 35, 10, 7),
(12, 'RHU-101', 'Gestión del Talento', 3, 140000, 30, 11, 12),
(13, 'CIV-101', 'Dibujo Técnico', 4, 160000, 25, 12, 13),
(14, 'ARQ-101', 'Diseño Arquitectónico', 4, 175000, 20, 13, 14),
(15, 'EDU-101', 'Fundamentos de Educación', 3, 130000, 35, 14, 15),
(16, 'DIS-101', 'Diseño Digital', 4, 155000, 25, 15, 16),
(17, 'ECO-101', 'Introducción a la Economía', 4, 150000, 30, 16, 17),
(18, 'FAR-101', 'Química Farmacéutica', 5, 185000, 20, 17, 18),
(19, 'NUT-101', 'Nutrición General', 4, 160000, 25, 18, 19),
(20, 'PER-101', 'Redacción Periodística', 3, 135000, 30, 19, 20);
GO

-- INSERTAR PERIODOS ACADEMICOS
INSERT INTO PeriodoAcademico
VALUES
(1, 'I Cuatrimestre 2021', '2021-01-11', '2021-04-24', '2020-12-01', '2021-01-08'),
(2, 'II Cuatrimestre 2021', '2021-05-03', '2021-08-14', '2021-04-01', '2021-04-30'),
(3, 'III Cuatrimestre 2021', '2021-09-06', '2021-12-18', '2021-08-02', '2021-09-03'),
(4, 'I Cuatrimestre 2022', '2022-01-10', '2022-04-23', '2021-12-01', '2022-01-07'),
(5, 'II Cuatrimestre 2022', '2022-05-02', '2022-08-13', '2022-04-01', '2022-04-29'),
(6, 'III Cuatrimestre 2022', '2022-09-05', '2022-12-17', '2022-08-01', '2022-09-02'),
(7, 'I Cuatrimestre 2023', '2023-01-16', '2023-04-29', '2022-12-01', '2023-01-13'),
(8, 'II Cuatrimestre 2023', '2023-05-08', '2023-08-19', '2023-04-03', '2023-05-05'),
(9, 'III Cuatrimestre 2023', '2023-09-04', '2023-12-16', '2023-08-01', '2023-09-01'),
(10, 'I Cuatrimestre 2024', '2024-01-15', '2024-04-27', '2023-12-01', '2024-01-12'),
(11, 'II Cuatrimestre 2024', '2024-05-06', '2024-08-17', '2024-04-01', '2024-05-03'),
(12, 'III Cuatrimestre 2024', '2024-09-02', '2024-12-14', '2024-08-01', '2024-08-30'),
(13, 'I Cuatrimestre 2025', '2025-01-13', '2025-04-26', '2024-12-02', '2025-01-10'),
(14, 'II Cuatrimestre 2025', '2025-05-05', '2025-08-16', '2025-04-01', '2025-05-02'),
(15, 'III Cuatrimestre 2025', '2025-09-01', '2025-12-13', '2025-08-01', '2025-08-29'),
(16, 'I Cuatrimestre 2026', '2026-01-12', '2026-04-25', '2025-12-01', '2026-01-09'),
(17, 'II Cuatrimestre 2026', '2026-05-04', '2026-08-15', '2026-04-01', '2026-05-01'),
(18, 'III Cuatrimestre 2026', '2026-08-31', '2026-12-12', '2026-08-03', '2026-08-28'),
(19, 'I Cuatrimestre 2027', '2027-01-11', '2027-04-24', '2026-12-01', '2027-01-08'),
(20, 'II Cuatrimestre 2027', '2027-05-03', '2027-08-14', '2027-04-01', '2027-04-30');
GO

-- INSERTAR MATRICULAS
INSERT INTO Matricula
VALUES
(1, 1, 17, '2026-04-10', 'Pagada', 15000, 'Beca parcial'),
(2, 2, 17, '2026-04-11', 'Pagada', 0, NULL),
(3, 3, 17, '2026-04-12', 'Pendiente', 10000, 'Pago pendiente'),
(4, 4, 17, '2026-04-13', 'Pagada', 0, NULL),
(5, 5, 17, '2026-04-14', 'Pagada', 20000, 'Descuento académico'),
(6, 6, 17, '2026-04-15', 'Anulada', 0, 'Solicitud del estudiante'),
(7, 7, 17, '2026-04-16', 'Pagada', 0, NULL),
(8, 8, 17, '2026-04-17', 'Pendiente', 0, NULL),
(9, 9, 17, '2026-04-18', 'Pagada', 5000, NULL),
(10, 10, 17, '2026-04-19', 'Pagada', 0, NULL),
(11, 11, 17, '2026-04-20', 'Pagada', 10000, 'Convenio empresarial'),
(12, 12, 17, '2026-04-21', 'Pendiente', 0, NULL),
(13, 13, 17, '2026-04-22', 'Pagada', 0, NULL),
(14, 14, 17, '2026-04-23', 'Pagada', 12000, 'Beca deportiva'),
(15, 15, 17, '2026-04-24', 'Pagada', 0, NULL),
(16, 16, 17, '2026-04-25', 'Pendiente', 0, 'Debe entregar documentos'),
(17, 17, 17, '2026-04-26', 'Pagada', 8000, NULL),
(18, 18, 17, '2026-04-27', 'Pagada', 0, NULL),
(19, 19, 17, '2026-04-28', 'Anulada', 0, 'Cambio de carrera'),
(20, 20, 17, '2026-04-29', 'Pagada', 5000, NULL);
GO

-- INSERTAR DETALLES DE MATRICULA
INSERT INTO DetalleMatricula
VALUES
(1, 1, 1, 92, 'Aprobado'),
(2, 2, 2, 78, 'Aprobado'),
(3, 3, 3, NULL, 'Matriculado'),
(4, 4, 4, 91, 'Aprobado'),
(5, 5, 5, 73, 'Aprobado'),
(6, 6, 6, NULL, 'Retirado'),
(7, 7, 7, 86, 'Aprobado'),
(8, 8, 8, NULL, 'Matriculado'),
(9, 9, 9, 95, 'Aprobado'),
(10, 10, 10, 68, 'Reprobado'),
(11, 11, 11, 82, 'Aprobado'),
(12, 12, 12, NULL, 'Matriculado'),
(13, 13, 13, 89, 'Aprobado'),
(14, 14, 14, 75, 'Aprobado'),
(15, 15, 15, 93, 'Aprobado'),
(16, 16, 16, NULL, 'Matriculado'),
(17, 17, 17, 70, 'Aprobado'),
(18, 18, 18, 64, 'Reprobado'),
(19, 19, 19, NULL, 'Retirado'),
(20, 20, 20, 88, 'Aprobado');
GO


-- CONSULTA SELECT
SELECT Nombre, PrimerApellido, Correo
FROM Estudiante;
GO

-- CONSULTA WHERE
SELECT *
FROM Matricula
WHERE Estado = 'Pagada';
GO

-- CONSULTA ORDER BY
SELECT NombreCurso, Costo
FROM Curso
ORDER BY Costo DESC;
GO

-- CONSULTA DISTINCT
SELECT DISTINCT Facultad
FROM Carrera;
GO

-- CONSULTA TOP
SELECT TOP 5 NombreCurso, Costo
FROM Curso
ORDER BY Costo DESC;
GO

-- CONSULTA LIKE
SELECT Nombre, PrimerApellido
FROM Estudiante
WHERE Nombre LIKE 'A%';
GO

-- CONSULTA BETWEEN
SELECT NombreCurso, Costo
FROM Curso
WHERE Costo BETWEEN 140000 AND 160000;
GO

-- CONSULTA IN
SELECT *
FROM Matricula
WHERE Estado IN ('Pagada', 'Pendiente');
GO

-- CONSULTA NOT
SELECT *
FROM Matricula
WHERE NOT Estado = 'Pagada';
GO

-- CONSULTA IS NULL
SELECT Nombre, PrimerApellido, Telefono
FROM Estudiante
WHERE Telefono IS NULL;
GO

-- CONSULTA IS NOT NULL
SELECT Nombre, PrimerApellido, Telefono
FROM Estudiante
WHERE Telefono IS NOT NULL;
GO

-- CONSULTA AND
SELECT Nombre, PrimerApellido, Especialidad, Salario
FROM Profesor
WHERE Salario > 1200000
AND Especialidad = 'Ingeniería Civil';
GO

-- CONSULTA OR
SELECT Nombre, PrimerApellido, IdCarrera
FROM Estudiante
WHERE IdCarrera = 1
OR IdCarrera = 3;
GO

-- CONSULTA GROUP BY
SELECT IdCarrera, COUNT(*) AS CantidadEstudiantes
FROM Estudiante
GROUP BY IdCarrera;
GO

-- CONSULTA HAVING
SELECT IdCarrera, COUNT(*) AS CantidadEstudiantes
FROM Estudiante
GROUP BY IdCarrera
HAVING COUNT(*) >= 2;
GO

-- CONSULTA COUNT
SELECT COUNT(*) AS TotalEstudiantes
FROM Estudiante;
GO

-- CONSULTA SUM
SELECT SUM(Costo) AS SumaTotalCursos
FROM Curso;
GO

-- CONSULTA AVG
SELECT AVG(Costo) AS PromedioCostoCursos
FROM Curso;
GO

-- CONSULTA MIN
SELECT MIN(Costo) AS CostoMinimo
FROM Curso;
GO

-- CONSULTA MAX
SELECT MAX(Costo) AS CostoMaximo
FROM Curso;
GO

-- CONSULTA INNER JOIN
SELECT
    E.Nombre,
    E.PrimerApellido,
    C.NombreCarrera
FROM Estudiante E
INNER JOIN Carrera C
ON E.IdCarrera = C.IdCarrera;
GO

-- CONSULTA LEFT JOIN
SELECT
    C.NombreCurso,
    P.Nombre AS NombreProfesor,
    P.PrimerApellido AS ApellidoProfesor
FROM Curso C
LEFT JOIN Profesor P
ON C.IdProfesor = P.IdProfesor;
GO

-- CONSULTA RIGHT JOIN
SELECT
    E.Nombre,
    E.PrimerApellido,
    C.NombreCarrera
FROM Estudiante E
RIGHT JOIN Carrera C
ON E.IdCarrera = C.IdCarrera;
GO

-- CONSULTA SUBCONSULTA
SELECT NombreCurso, Costo
FROM Curso
WHERE Costo > (
    SELECT AVG(Costo)
    FROM Curso
);
GO


-- CREAR VISTA ESTUDIANTES Y CARRERAS
CREATE VIEW VistaEstudiantesCarreras
AS
SELECT
    E.IdEstudiante,
    E.Identificacion,
    E.Nombre,
    E.PrimerApellido,
    E.Correo,
    C.NombreCarrera,
    C.Facultad
FROM Estudiante E
INNER JOIN Carrera C
ON E.IdCarrera = C.IdCarrera;
GO


-- CREAR VISTA CURSOS Y PROFES
CREATE VIEW VistaCursosProfesores
AS
SELECT
    C.IdCurso,
    C.CodigoCurso,
    C.NombreCurso,
    C.Costo,
    P.Nombre AS NombreProfesor,
    P.PrimerApellido AS ApellidoProfesor
FROM Curso C
LEFT JOIN Profesor P
ON C.IdProfesor = P.IdProfesor;
GO


-- CREAR VISTA MATRICULAS
CREATE VIEW VistaMatriculas
AS
SELECT
    M.IdMatricula,
    E.Nombre,
    E.PrimerApellido,
    P.NombrePeriodo,
    M.FechaMatricula,
    M.Estado,
    M.Descuento
FROM Matricula M
INNER JOIN Estudiante E
ON M.IdEstudiante = E.IdEstudiante
INNER JOIN PeriodoAcademico P
ON M.IdPeriodo = P.IdPeriodo;
GO


-- CREAR VISTA DETALLE MATRICULA
CREATE VIEW VistaDetalleMatricula
AS
SELECT
    D.IdDetalle,
    E.Nombre,
    E.PrimerApellido,
    C.NombreCurso,
    C.Costo,
    D.NotaFinal,
    D.EstadoCurso
FROM DetalleMatricula D
INNER JOIN Matricula M
ON D.IdMatricula = M.IdMatricula
INNER JOIN Estudiante E
ON M.IdEstudiante = E.IdEstudiante
INNER JOIN Curso C
ON D.IdCurso = C.IdCurso;
GO


-- CREAR VISTA ESTUDIANTES POR CARRERA
CREATE VIEW VistaEstudiantesPorCarrera
AS
SELECT
    C.NombreCarrera,
    COUNT(E.IdEstudiante) AS CantidadEstudiantes
FROM Carrera C
LEFT JOIN Estudiante E
ON C.IdCarrera = E.IdCarrera
GROUP BY C.NombreCarrera;
GO


-- CREAR VISTA RENDIMIENTO ACADEMICO
CREATE VIEW VistaRendimientoAcademico
AS
SELECT
    E.Nombre,
    E.PrimerApellido,
    C.NombreCurso,
    D.NotaFinal,
    D.EstadoCurso
FROM DetalleMatricula D
INNER JOIN Matricula M
ON D.IdMatricula = M.IdMatricula
INNER JOIN Estudiante E
ON M.IdEstudiante = E.IdEstudiante
INNER JOIN Curso C
ON D.IdCurso = C.IdCurso
WHERE D.NotaFinal IS NOT NULL;
GO


-- MOSTRAR VISTA ESTUDIANTES Y CARRERAS
SELECT *
FROM VistaEstudiantesCarreras;
GO


-- MOSTRAR VISTA CURSOS Y PROFESORES
SELECT *
FROM VistaCursosProfesores;
GO


-- MOSTRAR VISTA MATRICULAS
SELECT *
FROM VistaMatriculas;
GO


-- MOSTRAR VISTA DETALLE MATRICULA
SELECT *
FROM VistaDetalleMatricula;
GO


-- MOSTRAR VISTA ESTUDIANTES POR CARRERA
SELECT *
FROM VistaEstudiantesPorCarrera;
GO


-- MOSTRAR VISTA RENDIMIENTO ACADEMICO
SELECT *
FROM VistaRendimientoAcademico;
GO