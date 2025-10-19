-- ============================================================================
-- SECCIÓN 1: CREACIÓN DE LOGINS A NIVEL SERVIDOR
-- ============================================================================
-- Por qué: Los logins permiten autenticación en SQL Server

PRINT '========================================';
PRINT 'Creando logins a nivel servidor...';
PRINT '========================================';

USE master;
GO

-- Login para aplicaciones de solo lectura
CREATE LOGIN app_reader_login WITH PASSWORD = 'Reader@2025!Secure';
PRINT 'Login app_reader_login creado';

-- Login para aplicaciones que escriben datos
CREATE LOGIN app_writer_login WITH PASSWORD = 'Writer@2025!Secure';
PRINT 'Login app_writer_login creado';

-- Login para alumno (ejemplo de usuario final)
CREATE LOGIN alumno_login WITH PASSWORD = 'Alumno@2025!Test';
PRINT 'Login alumno_login creado';

PRINT '';

-- ============================================================================
-- SECCIÓN 2: CREACIÓN DE ROLES DE BASE DE DATOS
-- ============================================================================
-- Por qué: Los roles agrupan permisos y facilitan la administración

USE Academia2022;
GO

PRINT '========================================';
PRINT 'Creando roles de base de datos...';
PRINT '========================================';

-- Rol 1: AppReader - Solo lectura a vistas de la capa App
CREATE ROLE AppReader;
PRINT 'Rol AppReader creado - Acceso de solo lectura';

-- Rol 2: AppWriter - Lectura en App y escritura en tablas Academico
CREATE ROLE AppWriter;
PRINT 'Rol AppWriter creado - Acceso de lectura/escritura';

-- Rol 3: AlumnoRole - Para usuarios finales (alumnos)
CREATE ROLE AlumnoRole;
PRINT 'Rol AlumnoRole creado - Acceso limitado para alumnos';

PRINT '';