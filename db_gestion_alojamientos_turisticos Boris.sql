

-- ==================================================
-- CREACIÓN DE BASE DE DATOS
-- ==================================================

DROP DATABASE IF EXISTS gestion_alojamientos;

CREATE DATABASE gestion_alojamientos



-- ==================================================
-- CREACIÓN DE TABLAS
-- ==================================================

DROP TABLE IF EXISTS pagos CASCADE;
DROP TABLE IF EXISTS resenas CASCADE;
DROP TABLE IF EXISTS reservas CASCADE;
DROP TABLE IF EXISTS huespedes CASCADE;
DROP TABLE IF EXISTS alojamientos CASCADE;
DROP TABLE IF EXISTS propietarios CASCADE;

-- Tabla: propietarios
CREATE TABLE propietarios (
    id_propietario SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    apellido VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    telefono VARCHAR(20),
    fecha_registro DATE DEFAULT CURRENT_DATE
);

-- Tabla: alojamientos
CREATE TABLE alojamientos (
    id_alojamiento SERIAL PRIMARY KEY,
    id_propietario INTEGER NOT NULL,
    nombre VARCHAR(200) NOT NULL,
    descripcion TEXT,
    tipo VARCHAR(50) NOT NULL,
    direccion VARCHAR(250) NOT NULL,
    ciudad VARCHAR(100) NOT NULL,
    pais VARCHAR(100) NOT NULL,
    precio_noche DECIMAL(10,2) NOT NULL,
    capacidad_personas INTEGER NOT NULL,
    num_habitaciones INTEGER NOT NULL,
    num_banos INTEGER NOT NULL,
    activo BOOLEAN DEFAULT true,
    fecha_creacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_propietario) REFERENCES propietarios(id_propietario) ON DELETE CASCADE
);

-- Tabla: huespedes
CREATE TABLE huespedes (
    id_huesped SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    apellido VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    telefono VARCHAR(20),
    nacionalidad VARCHAR(100) NOT NULL,
    fecha_registro DATE DEFAULT CURRENT_DATE
);

-- Tabla: reservas
CREATE TABLE reservas (
    id_reserva SERIAL PRIMARY KEY,
    id_alojamiento INTEGER NOT NULL,
    id_huesped INTEGER NOT NULL,
    fecha_entrada DATE NOT NULL,
    fecha_salida DATE NOT NULL,
    num_personas INTEGER NOT NULL,
    precio_total DECIMAL(10,2) NOT NULL,
    estado VARCHAR(50) DEFAULT 'confirmada',
    fecha_reserva TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_alojamiento) REFERENCES alojamientos(id_alojamiento) ON DELETE CASCADE,
    FOREIGN KEY (id_huesped) REFERENCES huespedes(id_huesped) ON DELETE CASCADE,
    CHECK (fecha_salida > fecha_entrada)
);

-- Tabla: pagos
CREATE TABLE pagos (
    id_pago SERIAL PRIMARY KEY,
    id_reserva INTEGER NOT NULL,
    monto DECIMAL(10,2) NOT NULL,
    metodo_pago VARCHAR(50) NOT NULL,
    estado_pago VARCHAR(50) DEFAULT 'completado',
    fecha_pago TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_reserva) REFERENCES reservas(id_reserva) ON DELETE CASCADE
);

-- Tabla: resenas
CREATE TABLE resenas (
    id_resena SERIAL PRIMARY KEY,
    id_alojamiento INTEGER NOT NULL,
    id_huesped INTEGER NOT NULL,
    id_reserva INTEGER NOT NULL,
    calificacion INTEGER NOT NULL CHECK (calificacion BETWEEN 1 AND 5),
    comentario TEXT,
    fecha_resena TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_alojamiento) REFERENCES alojamientos(id_alojamiento) ON DELETE CASCADE,
    FOREIGN KEY (id_huesped) REFERENCES huespedes(id_huesped) ON DELETE CASCADE,
    FOREIGN KEY (id_reserva) REFERENCES reservas(id_reserva) ON DELETE CASCADE
);

-- ==================================================
-- INSERTAR DATOS DE PRUEBA
-- ==================================================

INSERT INTO propietarios (nombre, apellido, email, telefono) VALUES
('Carlos', 'Mendoza', 'carlos.mendoza@email.com', '+503-7123-4567'),
('María', 'González', 'maria.gonzalez@email.com', '+503-7234-5678'),
('José', 'Ramírez', 'jose.ramirez@email.com', '+503-7345-6789'),
('Ana', 'López', 'ana.lopez@email.com', '+503-7456-7890'),
('Pedro', 'Martínez', 'pedro.martinez@email.com', '+503-7567-8901');

INSERT INTO alojamientos (id_propietario, nombre, descripcion, tipo, direccion, ciudad, pais, precio_noche, capacidad_personas, num_habitaciones, num_banos, activo) VALUES
(1, 'Apartamento Centro Histórico', 'Hermoso apartamento en el corazón de San Salvador', 'apartamento', 'Calle Arce #245', 'San Salvador', 'El Salvador', 45.00, 4, 2, 1, true),
(1, 'Casa de Playa El Tunco', 'Casa completa frente al mar', 'casa', 'Boulevard El Tunco', 'La Libertad', 'El Salvador', 120.00, 8, 4, 3, true),
(2, 'Villa Lago de Coatepeque', 'Villa de lujo con vista al lago', 'villa', 'Carretera al Lago km 5', 'Santa Ana', 'El Salvador', 200.00, 10, 5, 4, true),
(2, 'Habitación Privada San Miguel', 'Habitación cómoda en zona segura', 'habitacion', 'Colonia Jardín #123', 'San Miguel', 'El Salvador', 25.00, 2, 1, 1, true),
(3, 'Apartamento Zona Rosa', 'Moderno apartamento en zona exclusiva', 'apartamento', 'Boulevard del Hipódromo', 'San Salvador', 'El Salvador', 65.00, 4, 2, 2, true),
(3, 'Casa Ruta de las Flores', 'Casa tradicional en pueblo pintoresco', 'casa', 'Calle Principal Juayúa', 'Sonsonate', 'El Salvador', 80.00, 6, 3, 2, true),
(4, 'Estudio Escalón', 'Estudio minimalista totalmente equipado', 'apartamento', 'Paseo Escalón #567', 'San Salvador', 'El Salvador', 40.00, 2, 1, 1, false),
(4, 'Cabaña Montaña Cerro Verde', 'Cabaña rústica en área natural', 'casa', 'Parque Nacional Cerro Verde', 'Santa Ana', 'El Salvador', 55.00, 4, 2, 1, true),
(5, 'Loft Moderno Santa Tecla', 'Loft industrial renovado', 'apartamento', 'Calle Nueva #789', 'La Libertad', 'El Salvador', 75.00, 3, 1, 1, true),
(5, 'Penthouse San Benito', 'Penthouse de lujo con terraza', 'apartamento', 'Colonia San Benito', 'San Salvador', 'El Salvador', 150.00, 6, 3, 3, true);

INSERT INTO huespedes (nombre, apellido, email, telefono, nacionalidad) VALUES
('Laura', 'Smith', 'laura.smith@email.com', '+1-555-0101', 'Estados Unidos'),
('Juan', 'Pérez', 'juan.perez@email.com', '+503-6123-4567', 'El Salvador'),
('Sophie', 'Dubois', 'sophie.dubois@email.com', '+33-6-12-34-56-78', 'Francia'),
('Marco', 'Rossi', 'marco.rossi@email.com', '+39-333-123-4567', 'Italia'),
('Emma', 'Johnson', 'emma.johnson@email.com', '+1-555-0202', 'Estados Unidos'),
('Diego', 'Fernández', 'diego.fernandez@email.com', '+52-55-1234-5678', 'México'),
('Yuki', 'Tanaka', 'yuki.tanaka@email.com', '+81-90-1234-5678', 'Japón'),
('Hans', 'Mueller', 'hans.mueller@email.com', '+49-176-12345678', 'Alemania'),
('Isabella', 'Costa', 'isabella.costa@email.com', '+55-11-98765-4321', 'Brasil'),
('Oliver', 'Brown', 'oliver.brown@email.com', '+44-7700-900123', 'Reino Unido');

INSERT INTO reservas (id_alojamiento, id_huesped, fecha_entrada, fecha_salida, num_personas, precio_total, estado) VALUES
(1, 1, '2025-06-15', '2025-06-20', 2, 225.00, 'completada'),
(2, 2, '2025-07-01', '2025-07-07', 6, 720.00, 'confirmada'),
(3, 3, '2025-08-10', '2025-08-15', 8, 1000.00, 'confirmada'),
(4, 4, '2025-06-20', '2025-06-25', 2, 125.00, 'completada'),
(5, 5, '2025-07-15', '2025-07-18', 3, 195.00, 'confirmada'),
(6, 6, '2025-08-01', '2025-08-05', 4, 320.00, 'confirmada'),
(1, 7, '2025-09-10', '2025-09-15', 2, 225.00, 'confirmada'),
(8, 8, '2025-07-20', '2025-07-25', 4, 275.00, 'completada'),
(9, 9, '2025-08-15', '2025-08-18', 2, 225.00, 'confirmada'),
(10, 10, '2025-09-01', '2025-09-05', 4, 600.00, 'confirmada'),
(2, 1, '2025-10-01', '2025-10-07', 8, 720.00, 'confirmada'),
(3, 5, '2025-11-15', '2025-11-20', 10, 1000.00, 'confirmada'),
(5, 2, '2025-12-20', '2025-12-25', 4, 325.00, 'confirmada'),
(6, 3, '2026-01-10', '2026-01-15', 6, 400.00, 'pendiente');

INSERT INTO pagos (id_reserva, monto, metodo_pago, estado_pago) VALUES
(1, 225.00, 'tarjeta', 'completado'),
(2, 720.00, 'paypal', 'completado'),
(3, 1000.00, 'transferencia', 'completado'),
(4, 125.00, 'tarjeta', 'completado'),
(5, 195.00, 'tarjeta', 'completado'),
(6, 320.00, 'paypal', 'completado'),
(7, 225.00, 'tarjeta', 'completado'),
(8, 275.00, 'efectivo', 'completado'),
(9, 225.00, 'tarjeta', 'completado'),
(10, 600.00, 'transferencia', 'completado'),
(11, 720.00, 'tarjeta', 'completado'),
(12, 1000.00, 'paypal', 'completado'),
(13, 325.00, 'tarjeta', 'completado');

INSERT INTO resenas (id_alojamiento, id_huesped, id_reserva, calificacion, comentario) VALUES
(1, 1, 1, 5, 'Excelente ubicación y muy limpio. Altamente recomendado.'),
(2, 2, 2, 4, 'La casa es hermosa, pero el WiFi podría ser mejor.'),
(3, 3, 3, 5, 'Vista espectacular del lago. Una experiencia inolvidable.'),
(4, 4, 4, 4, 'Habitación cómoda y anfitrión muy amable.'),
(5, 5, 5, 5, 'Apartamento moderno y bien equipado. Perfecto para mi estadía.'),
(6, 6, 6, 5, 'Pueblo encantador y la casa tiene mucho carácter.'),
(1, 7, 7, 4, 'Buena experiencia en general, solo faltaba aire acondicionado.'),
(8, 8, 8, 5, 'Cabaña acogedora en medio de la naturaleza. Muy relajante.');

-- Verificación de datos
SELECT * FROM propietarios;

SELECT * FROM alojamientos;

SELECT * FROM huespedes;

SELECT * FROM reservas;

SELECT * FROM pagos;

SELECT * FROM resenas;



-- ==================================================
-- CONSULTAS SQL - GESTIÓN DE ALOJAMIENTOS
-- ==================================================

-- ==================================================
-- 1. INSERT - Insertar propietario
-- Agregar un nuevo propietario
-- ==================================================

INSERT INTO propietarios (nombre, apellido, email, telefono)
VALUES ('Ricardo', 'Castro', 'ricardo.castro@email.com', '+503-7000-1111');

select  nombre, apellido, email, telefono 
from propietarios 
where nombre= 'Ricardo' and apellido= 'Castro';


select * from propietarios;


-- ==================================================
-- 2. INSERT - Insertar alojamiento
-- Crear alojamiento vinculado
-- ==================================================

INSERT INTO alojamientos (
    id_propietario,
    nombre,
    descripcion,
    tipo,
    direccion,
    ciudad,
    pais,
    precio_noche,
    capacidad_personas,
    num_habitaciones,
    num_banos,
    activo
)
VALUES (
    1,
    'Casa Familiar Suchitoto',
    'Hermosa casa colonial en Suchitoto',
    'casa',
    'Calle Central #12',
    'Suchitoto',
    'El Salvador',
    95.00,
    5,
    3,
    2,
    true
);


select id_propietario, nombre, descripcion, tipo, direccion, ciudad, pais, precio_noche,
    capacidad_personas, num_habitaciones, num_banos, activo
from alojamientos
where direccion='Calle Central #12';


-- ==================================================
-- 3. INSERT - Huésped y reserva
-- Registrar huésped y reserva
-- ==================================================

INSERT INTO huespedes (nombre, apellido, email, telefono, nacionalidad)
VALUES ('Andrés','Navarro','andres.navarro@email.com','+503-7999-8888','El Salvador');

INSERT INTO reservas (id_alojamiento, id_huesped, fecha_entrada, fecha_salida, num_personas, precio_total, estado )
VALUES (1, 11, '2026-02-01', '2026-02-05', 2, 180.00, 'confirmada');

-- selecciona valores y obtiene el id_huesped del huésped cuyo correo coincide
SELECT
    1,
    h.id_huesped,
    '2026-02-01',
    '2026-02-05',
    2,
    180.00,
    'confirmada'
FROM huespedes h
WHERE h.email = 'andres.navarro@email.com';



-- ==================================================
-- 4. INSERT - Insertar pago
-- Registrar pago
-- ==================================================

INSERT INTO pagos (id_reserva, monto, metodo_pago, estado_pago)
VALUES (15,180.00,'tarjeta','completado');

SELECT *
FROM pagos
WHERE id_reserva = 15;

-- ==================================================
-- 5. SELECT - Alojamientos activos
-- Filtrar activos
-- ==================================================

SELECT *
FROM alojamientos
WHERE activo = true;


-- ==================================================
-- 6. SELECT - Huéspedes por país
-- Filtrar por nacionalidad
-- ==================================================

SELECT nombre, apellido, nacionalidad
FROM huespedes
WHERE nacionalidad = 'Estados Unidos';


-- ==================================================
-- 7. SELECT - Reservas por fechas
-- Uso de BETWEEN
-- ==================================================

SELECT *
FROM reservas
WHERE fecha_entrada BETWEEN '2025-07-01' AND '2025-08-31';


-- ==================================================
-- 8. UPDATE - Actualizar precio
-- Modificar precio
-- ==================================================

UPDATE alojamientos
SET precio_noche = 85.00
WHERE id_alojamiento = 9;

SELECT nombre, precio_noche from alojamientos WHERE id_alojamiento = 9;

-- ==================================================
-- 9. UPDATE - Estado reserva
-- Actualizar estado
-- ==================================================

UPDATE reservas
SET estado = 'completada'
WHERE id_reserva = 14;

SELECT * from reservas WHERE id_reserva = 14;


-- ==================================================
-- 10. DELETE - Eliminar reseña
-- DELETE WHERE
-- ==================================================
-- primero se consultara el registro donde id_resena = 8
SELECT * from resenas WHERE id_resena = 8;
-- luego de elimina el registro donde id_resena = 8
DELETE FROM resenas
WHERE id_resena = 8;
-- verifica si se ha eliminado el  registro con id_resena = 8
SELECT * from resenas;



-- ==================================================
-- 11. JOIN - Reservas + huésped
-- INNER JOIN
-- ==================================================

SELECT r.id_reserva, h.nombre, h.apellido, r.fecha_entrada, r.fecha_salida, r.estado
FROM reservas r
INNER JOIN huespedes h
ON r.id_huesped = h.id_huesped;


-- ==================================================
-- 12. JOIN - Alojamiento completo
-- INNER JOIN múltiple
-- ==================================================

SELECT a.nombre AS alojamiento, p.nombre AS propietario, p.apellido,
    a.ciudad, a.precio_noche
FROM alojamientos a
INNER JOIN propietarios p
ON a.id_propietario = p.id_propietario;


-- ==================================================
-- 13. JOIN - Pagos + reservas
-- JOIN combinado
-- ==================================================

SELECT pa.id_pago, pa.monto, pa.metodo_pago, r.estado, r.fecha_entrada
FROM pagos pa
INNER JOIN reservas r
ON pa.id_reserva = r.id_reserva;


-- ==================================================
-- 14. LEFT JOIN - Sin reseñas
-- Incluye nulls
-- ==================================================

SELECT a.id_alojamiento, a.nombre
FROM alojamientos a
LEFT JOIN resenas re
ON a.id_alojamiento = re.id_alojamiento
WHERE re.id_resena IS NULL;


-- ==================================================
-- 15. LEFT JOIN - Sin reservas
-- Filtrar null
-- ==================================================

SELECT a.id_alojamiento, a.nombre
FROM alojamientos a
LEFT JOIN reservas r
ON a.id_alojamiento = r.id_alojamiento
WHERE r.id_reserva IS NULL;


-- ==================================================
-- 16. AGG - Total ingresos
-- SUM
-- ==================================================

SELECT
    SUM(monto) AS total_ingresos
FROM pagos;


-- ==================================================
-- 17. AGG - Promedio rating
-- AVG
-- ==================================================

SELECT
    AVG(calificacion) AS promedio_calificacion
FROM resenas;


-- ==================================================
-- 18. AGG - Top alojamientos
-- COUNT + LIMIT
-- ==================================================

SELECT
    a.nombre,
    COUNT(r.id_reserva) AS total_reservas
FROM alojamientos a
INNER JOIN reservas r
ON a.id_alojamiento = r.id_alojamiento
GROUP BY a.nombre
ORDER BY total_reservas DESC
LIMIT 5;


-- ==================================================
-- 19. HAVING - Más de 3 reservas
-- GROUP BY + HAVING
-- ==================================================

SELECT
    id_alojamiento,
    COUNT(*) AS cantidad_reservas
FROM reservas
GROUP BY id_alojamiento
HAVING COUNT(*) > 1;


-- ==================================================
-- 20. Subconsulta - Alojamiento más caro
-- Subquery
-- ==================================================

SELECT nombre, precio_noche
FROM alojamientos
WHERE precio_noche = (
    SELECT MAX(precio_noche)
    FROM alojamientos
);





