-- Activa la salida de mensajes por consola para poder ver los DBMS_OUTPUT.PUT_LINE
SET SERVEROUTPUT ON;

-- 1. CREACIÓN DE LA TABLA (Omite este bloque si la tabla ya existe)
CREATE TABLE CALIFICACIONES (
    ID_ALUMNO NUMBER PRIMARY KEY,          -- Identificador único del alumno (llave primaria)
    NOMBRE NVARCHAR2(50) NOT NULL,         -- Nombre del alumno en formato Unicode, máximo 50 caracteres
    CALIFICACION NUMBER NOT NULL,          -- Calificación numérica del alumno, obligatoria
    ESTADO NVARCHAR2(50) NOT NULL          -- Estado ('Aprobado' o 'Reprobado'), obligatorio
);

-- 2. PROCEDIMIENTO PARA INSERTAR ALUMNOS
CREATE OR REPLACE PROCEDURE InsertAlumnos (
    p_id_alumno    IN NUMBER,              -- Parámetro de entrada para el ID del alumno
    p_nombre       IN NVARCHAR2,           -- Parámetro de entrada para el nombre del alumno
    p_calificacion IN NUMBER               -- Parámetro de entrada para la calificación del alumno
) AS
    v_estado NVARCHAR2(30);                -- Variable local para guardar si el alumno aprobó o reprobó
BEGIN
    -- Evalúa si la calificación es mayor o igual a 70
    IF p_calificacion >= 70 THEN
        v_estado := 'Aprobado';            -- Asigna 'Aprobado' si cumple la condición
    ELSE
        v_estado := 'Reprobado';           -- Asigna 'Reprobado' si es menor a 70
    END IF;

    -- Inserta el registro completo en la tabla CALIFICACIONES
    INSERT INTO CALIFICACIONES (
        ID_ALUMNO,                         -- Columna del ID
        NOMBRE,                            -- Columna del nombre
        CALIFICACION,                      -- Columna de la calificación
        ESTADO                             -- Columna del estado
    )
    VALUES (
        p_id_alumno,                       -- Valor del parámetro ID
        p_nombre,                          -- Valor del parámetro nombre
        p_calificacion,                    -- Valor del parámetro calificación
        v_estado                           -- Valor calculado en la variable local v_estado
    );

    COMMIT;                                -- Guarda permanentemente los cambios en la base de datos
END;
/

-- 3. INSERTAR LOS 50 ALUMNOS
BEGIN
    -- Llama al procedimiento InsertAlumnos pasando (ID, Nombre, Calificación)
    InsertAlumnos(1, 'Juan Pérez', 85);
    InsertAlumnos(2, 'María Gómez', 92);
    InsertAlumnos(3, 'Luis Hernández', 68);
    InsertAlumnos(4, 'Ana López', 75);
    InsertAlumnos(5, 'Carlos Martínez', 55);
    InsertAlumnos(6, 'Laura Ramírez', 98);
    InsertAlumnos(7, 'Pedro Torres', 70);
    InsertAlumnos(8, 'Sofía Flores', 88);
    InsertAlumnos(9, 'Diego Cruz', 45);
    InsertAlumnos(10, 'Valeria Morales', 79);
    InsertAlumnos(11, 'Jorge Sánchez', 83);
    InsertAlumnos(12, 'Daniela Rivera', 66);
    InsertAlumnos(13, 'Miguel Ortiz', 91);
    InsertAlumnos(14, 'Fernanda Castillo', 72);
    InsertAlumnos(15, 'Ricardo Vargas', 59);
    InsertAlumnos(16, 'Paola Mendoza', 87);
    InsertAlumnos(17, 'Andrés Rojas', 100);
    InsertAlumnos(18, 'Camila Herrera', 64);
    InsertAlumnos(19, 'Eduardo Medina', 77);
    InsertAlumnos(20, 'Gabriela Aguilar', 81);
    InsertAlumnos(21, 'Fernando Guzmán', 49);
    InsertAlumnos(22, 'Isabel Reyes', 95);
    InsertAlumnos(23, 'Roberto Núñez', 73);
    InsertAlumnos(24, 'Mariana Silva', 69);
    InsertAlumnos(25, 'Héctor Ramos', 84);
    InsertAlumnos(26, 'Santiago Torres', 90);
    InsertAlumnos(27, 'Valentina Ríos', 78);
    InsertAlumnos(28, 'Emilio Vargas', 65);
    InsertAlumnos(29, 'Camila Herrera', 92);
    InsertAlumnos(30, 'Diego Cruz', 55);
    InsertAlumnos(31, 'Valeria Morales', 80);
    InsertAlumnos(32, 'Jorge Sánchez', 70);
    InsertAlumnos(33, 'Daniela Rivera', 60);
    InsertAlumnos(34, 'Miguel Ortiz', 95);
    InsertAlumnos(35, 'Fernanda Castillo', 75);
    InsertAlumnos(36, 'Ricardo Vargas', 50);
    InsertAlumnos(37, 'Paola Mendoza', 85);
    InsertAlumnos(38, 'Andrés Rojas', 90);
    InsertAlumnos(39, 'Camila Herrera', 65);
    InsertAlumnos(40, 'Eduardo Medina', 78);
    InsertAlumnos(41, 'Gabriela Aguilar', 82);
    InsertAlumnos(42, 'Fernando Guzmán', 55);
    InsertAlumnos(43, 'Isabel Reyes', 88);
    InsertAlumnos(44, 'Roberto Núñez', 72);
    InsertAlumnos(45, 'Mariana Silva', 68);
    InsertAlumnos(46, 'Héctor Ramos', 80);
    InsertAlumnos(47, 'Santiago Torres', 90);
    InsertAlumnos(48, 'Valentina Ríos', 75);
    InsertAlumnos(49, 'Emilio Vargas', 60);
    InsertAlumnos(50, 'Camila Herrera', 95);
END;
/

-- 4. PROCEDIMIENTO PARA CONSULTAR ALUMNOS
CREATE OR REPLACE PROCEDURE ConsultarAlumnos AS
BEGIN
    -- Imprime el título del reporte en la consola
    DBMS_OUTPUT.PUT_LINE('=== LISTADO DE ALUMNOS ===');

    -- Recorre fila por fila el resultado del SELECT usando el alias 'reg'
    FOR reg IN (
        SELECT
            ID_ALUMNO,                     -- Selecciona el ID del alumno
            NOMBRE,                        -- Selecciona el nombre del alumno
            CALIFICACION,                  -- Selecciona la calificación
            ESTADO                         -- Selecciona el estado
        FROM CALIFICACIONES                -- Indica la tabla de origen
        ORDER BY ID_ALUMNO ASC             -- Ordena los resultados por ID de menor a mayor
    ) LOOP
        -- Imprime los datos de cada alumno
        DBMS_OUTPUT.PUT_LINE('ID: ' || reg.ID_ALUMNO);
        DBMS_OUTPUT.PUT_LINE('Nombre: ' || reg.NOMBRE);
        -- Formatea la calificación a 2 decimales y quita espacios extra con TRIM
        DBMS_OUTPUT.PUT_LINE('Calificacion: ' || TRIM(TO_CHAR(reg.CALIFICACION, '990.00')));
        DBMS_OUTPUT.PUT_LINE('Estado: ' || reg.ESTADO);
        DBMS_OUTPUT.PUT_LINE('---------------------------');
    END LOOP;
END;
/

-- 5. EJECUCIÓN DE LA CONSULTA
BEGIN
    ConsultarAlumnos;                      -- Llama al procedimiento para mostrar los 50 alumnos en consola
END;
/