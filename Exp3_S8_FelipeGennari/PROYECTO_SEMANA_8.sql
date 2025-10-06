
CREATE TABLE region (
    id_region NUMBER(4) GENERATED ALWAYS AS IDENTITY START WITH 1 INCREMENT BY 1,
    nom_region VARCHAR2(255) NOT NULL,
    CONSTRAINT region_pk PRIMARY KEY (id_region)
);

CREATE TABLE comuna (
    id_comuna NUMBER(4) GENERATED ALWAYS AS IDENTITY START WITH 1 INCREMENT BY 1,
    nom_comuna VARCHAR2(100) NOT NULL,
    cod_region NUMBER(4) NOT NULL,
    CONSTRAINT comuna_pk PRIMARY KEY (id_comuna),
    CONSTRAINT comuna_fk_region FOREIGN KEY (cod_region) REFERENCES region(id_region)
);

CREATE TABLE afp (
    id_afp NUMBER(5) GENERATED ALWAYS AS IDENTITY START WITH 210 INCREMENT BY 6,
    nom_afp VARCHAR2(255) NOT NULL,
    CONSTRAINT afp_pk PRIMARY KEY (id_afp)
);

CREATE TABLE salud (
    id_salud NUMBER(4) NOT NULL,
    nom_salud VARCHAR2(40) NOT NULL,
    CONSTRAINT salud_pk PRIMARY KEY (id_salud)
);

CREATE TABLE categoria (
    id_categoria NUMBER(3) GENERATED ALWAYS AS IDENTITY START WITH 1 INCREMENT BY 1,
    nombre_categoria VARCHAR2(255) NOT NULL,
    CONSTRAINT categoria_pk PRIMARY KEY (id_categoria)
);

CREATE TABLE marca (
    id_marca NUMBER(3) GENERATED ALWAYS AS IDENTITY START WITH 1 INCREMENT BY 1,
    nombre_marca VARCHAR2(25) NOT NULL,
    CONSTRAINT marca_pk PRIMARY KEY (id_marca),
    CONSTRAINT marca_un UNIQUE (nombre_marca)
);

CREATE TABLE proveedor (
    id_proveedor NUMBER(5) GENERATED ALWAYS AS IDENTITY START WITH 1 INCREMENT BY 1,
    nombre_proveedor VARCHAR2(150) NOT NULL,
    rut_proveedor VARCHAR2(10) NOT NULL,
    telefono VARCHAR2(10) NOT NULL,
    email VARCHAR2(200) NOT NULL,
    direccion VARCHAR2(200) NOT NULL,
    cod_comuna NUMBER(4) NOT NULL,
    CONSTRAINT proveedor_pk PRIMARY KEY (id_proveedor),
    CONSTRAINT proveedor_fk_comuna FOREIGN KEY (cod_comuna) REFERENCES comuna(id_comuna),
    CONSTRAINT proveedor_email_un UNIQUE (email)
);

CREATE TABLE producto (
    id_producto NUMBER(4) GENERATED ALWAYS AS IDENTITY START WITH 1 INCREMENT BY 1,
    nombre_producto VARCHAR2(100) NOT NULL,
    precio_unitario NUMBER NOT NULL,
    origen_nacional CHAR(1) NOT NULL,
    stock_minimo NUMBER(3) NOT NULL,
    activo CHAR(1) NOT NULL,
    cod_marca NUMBER(3) NOT NULL,
    cod_categoria NUMBER(3) NOT NULL,
    cod_proveedor NUMBER(5) NOT NULL,
    CONSTRAINT producto_pk PRIMARY KEY (id_producto),
    CONSTRAINT producto_fk_categoria FOREIGN KEY (cod_categoria) REFERENCES categoria(id_categoria),
    CONSTRAINT producto_fk_marca FOREIGN KEY (cod_marca) REFERENCES marca(id_marca),
    CONSTRAINT producto_fk_proveedor FOREIGN KEY (cod_proveedor) REFERENCES proveedor(id_proveedor),
    CONSTRAINT producto_ck_stock CHECK (stock_minimo >= 3)
);

CREATE TABLE empleado (
    id_empleado NUMBER(4) NOT NULL,
    rut_empleado VARCHAR2(10) NOT NULL,
    nombre_empleado VARCHAR2(25) NOT NULL,
    apellido_paterno VARCHAR2(25) NOT NULL,
    apellido_materno VARCHAR2(25) NOT NULL,
    fecha_contratacion DATE NOT NULL,
    sueldo_base NUMBER(10) NOT NULL,
    bono_jefatura NUMBER(10),
    activo CHAR(1) NOT NULL,
    tipo_empleado VARCHAR2(25) NOT NULL,
    cod_empleado NUMBER(4),
    cod_salud NUMBER(4) NOT NULL,
    cod_afp NUMBER(5) NOT NULL,
    CONSTRAINT empleado_pk PRIMARY KEY (id_empleado),
    CONSTRAINT empleado_fk_afp FOREIGN KEY (cod_afp) REFERENCES afp(id_afp),
    CONSTRAINT empleado_fk_salud FOREIGN KEY (cod_salud) REFERENCES salud(id_salud),
    CONSTRAINT empleado_fk_empleado FOREIGN KEY (cod_empleado) REFERENCES empleado(id_empleado),
    CONSTRAINT empleado_ck_sueldo CHECK (sueldo_base >= 400000)
);

CREATE TABLE administrativo (
    id_empleado NUMBER(4) NOT NULL,
    CONSTRAINT administrativo_pk PRIMARY KEY (id_empleado),
    CONSTRAINT admin_fk_empleado FOREIGN KEY (id_empleado) REFERENCES empleado(id_empleado)
);

CREATE TABLE vendedor (
    id_empleado NUMBER(4) NOT NULL,
    comision_venta NUMBER(5,2) NOT NULL,
    CONSTRAINT vendedor_pk PRIMARY KEY (id_empleado),
    CONSTRAINT vendedor_fk_empleado FOREIGN KEY (id_empleado) REFERENCES empleado(id_empleado),
    CONSTRAINT vendedor_ck_comision CHECK (comision_venta BETWEEN 0 AND 0.25)
);

CREATE TABLE medio_pago (
    id_mpago NUMBER(3) GENERATED ALWAYS AS IDENTITY START WITH 10 INCREMENT BY 1,
    nombre_mpago VARCHAR2(50) NOT NULL,
    CONSTRAINT medio_pago_pk PRIMARY KEY (id_mpago)
);

CREATE TABLE venta (
    id_venta NUMBER(4) GENERATED ALWAYS AS IDENTITY START WITH 5050 INCREMENT BY 3,
    fecha_venta DATE NOT NULL,
    total_venta NUMBER(10) NOT NULL,
    cod_mpago NUMBER(3) NOT NULL,
    cod_empleado NUMBER(4) NOT NULL,
    CONSTRAINT venta_pk PRIMARY KEY (id_venta),
    CONSTRAINT venta_fk_empleado FOREIGN KEY (cod_empleado) REFERENCES empleado(id_empleado),
    CONSTRAINT venta_fk_medio_pago FOREIGN KEY (cod_mpago) REFERENCES medio_pago(id_mpago)
);

CREATE TABLE detalle_venta (
    cod_venta NUMBER(4) NOT NULL,
    cod_producto NUMBER(4) NOT NULL,
    cantidad NUMBER(6) NOT NULL,
    CONSTRAINT detalle_venta_pk PRIMARY KEY (cod_venta, cod_producto),
    CONSTRAINT det_venta_fk_producto FOREIGN KEY (cod_producto) REFERENCES producto(id_producto),
    CONSTRAINT det_venta_fk_venta FOREIGN KEY (cod_venta) REFERENCES venta(id_venta),
    CONSTRAINT detalle_ck_cantidad CHECK (cantidad > 0)
);



-- Secuencia para SALUD
CREATE SEQUENCE seq_salud
    START WITH 3050
    INCREMENT BY 10
    NOCACHE;

-- Secuencia para EMPLEADO
CREATE SEQUENCE seq_empleado
    START WITH 850
    INCREMENT BY 3
    NOCACHE;


-- Tabla REGION
INSERT INTO region (nom_region) VALUES ('Arica y Parinacota');
INSERT INTO region (nom_region) VALUES ('Antofagasta');
INSERT INTO region (nom_region) VALUES ('Coquimbo');
INSERT INTO region (nom_region) VALUES ('Los Ríos');

-- Tabla MEDIO_PAGO
INSERT INTO medio_pago (nombre_mpago) VALUES ('Transferencia');
INSERT INTO medio_pago (nombre_mpago) VALUES ('Tarjeta Débito');
INSERT INTO medio_pago (nombre_mpago) VALUES ('Tarjeta Crédito');
INSERT INTO medio_pago (nombre_mpago) VALUES ('Efectivo');

-- Tabla AFP
INSERT INTO afp (nom_afp) VALUES ('Modelo');
INSERT INTO afp (nom_afp) VALUES ('Capital');
INSERT INTO afp (nom_afp) VALUES ('Uno');
INSERT INTO afp (nom_afp) VALUES ('Planvital');

-- Tabla SALUD usando la secuencia
INSERT INTO salud (id_salud, nom_salud) VALUES (seq_salud.NEXTVAL, 'Fonasa');
INSERT INTO salud (id_salud, nom_salud) VALUES (seq_salud.NEXTVAL, 'Isapre Vida Tres');
INSERT INTO salud (id_salud, nom_salud) VALUES (seq_salud.NEXTVAL, 'Isapre Consalud');
INSERT INTO salud (id_salud, nom_salud) VALUES (seq_salud.NEXTVAL, 'Isapre Nueva Masvida');

-- Tabla EMPLEADO usando secuencia
INSERT INTO empleado (id_empleado, rut_empleado, nombre_empleado, apellido_paterno, apellido_materno,
                      fecha_contratacion, sueldo_base, bono_jefatura, activo, tipo_empleado,
                      cod_empleado, cod_salud, cod_afp)
VALUES (seq_empleado.NEXTVAL, '14567890-2', 'Matías', 'Fuenzalida', 'Guerra', DATE '2024-02-10', 960000, 85000, 'S', 'Vendedor', NULL, 3050, 210);

INSERT INTO empleado (id_empleado, rut_empleado, nombre_empleado, apellido_paterno, apellido_materno,
                      fecha_contratacion, sueldo_base, bono_jefatura, activo, tipo_empleado,
                      cod_empleado, cod_salud, cod_afp)
VALUES (seq_empleado.NEXTVAL, '15322987-4', 'Pamela', 'Contreras', 'Aguilera', DATE '2024-03-22', 910000, 78000, 'S', 'Vendedor', NULL, 3060, 216);

INSERT INTO empleado (id_empleado, rut_empleado, nombre_empleado, apellido_paterno, apellido_materno,
                      fecha_contratacion, sueldo_base, bono_jefatura, activo, tipo_empleado,
                      cod_empleado, cod_salud, cod_afp)
VALUES (seq_empleado.NEXTVAL, '17654321-6', 'Gustavo', 'Rojas', 'Valdés', DATE '2024-05-18', 870000, 72000, 'S', 'Vendedor', NULL, 3070, 222);

INSERT INTO empleado (id_empleado, rut_empleado, nombre_empleado, apellido_paterno, apellido_materno,
                      fecha_contratacion, sueldo_base, bono_jefatura, activo, tipo_empleado,
                      cod_empleado, cod_salud, cod_afp)
VALUES (seq_empleado.NEXTVAL, '18899876-9', 'Daniela', 'Ortiz', 'Mella', DATE '2024-06-01', 565000, NULL, 'S', 'Vendedor', NULL, 3080, 228);

INSERT INTO empleado (id_empleado, rut_empleado, nombre_empleado, apellido_paterno, apellido_materno,
                      fecha_contratacion, sueldo_base, bono_jefatura, activo, tipo_empleado,
                      cod_empleado, cod_salud, cod_afp)
VALUES (seq_empleado.NEXTVAL, '19988776-1', 'Rodrigo', 'Espinoza', 'Paredes', DATE '2024-05-20', 590000, NULL, 'S', 'Administrativo', NULL, 3050, 210);

INSERT INTO empleado (id_empleado, rut_empleado, nombre_empleado, apellido_paterno, apellido_materno,
                      fecha_contratacion, sueldo_base, bono_jefatura, activo, tipo_empleado,
                      cod_empleado, cod_salud, cod_afp)
VALUES (seq_empleado.NEXTVAL, '20233455-8', 'Camila', 'Navarrete', 'Bravo', DATE '2024-07-15', 610000, NULL, 'S', 'Vendedor', NULL, 3060, 216);

INSERT INTO empleado (id_empleado, rut_empleado, nombre_empleado, apellido_paterno, apellido_materno,
                      fecha_contratacion, sueldo_base, bono_jefatura, activo, tipo_empleado,
                      cod_empleado, cod_salud, cod_afp)
VALUES (seq_empleado.NEXTVAL, '21345678-2', 'Ignacio', 'Pérez', 'Silva', DATE '2024-08-10', 620000, NULL, 'S', 'Vendedor', NULL, 3070, 222);

INSERT INTO empleado (id_empleado, rut_empleado, nombre_empleado, apellido_paterno, apellido_materno,
                      fecha_contratacion, sueldo_base, bono_jefatura, activo, tipo_empleado,
                      cod_empleado, cod_salud, cod_afp)
VALUES (seq_empleado.NEXTVAL, '22444555-7', 'Bárbara', 'Vergara', 'Henríquez', DATE '2024-08-25', 635000, NULL, 'S', 'Administrativo', NULL, 3080, 228);

INSERT INTO empleado (id_empleado, rut_empleado, nombre_empleado, apellido_paterno, apellido_materno,
                      fecha_contratacion, sueldo_base, bono_jefatura, activo, tipo_empleado,
                      cod_empleado, cod_salud, cod_afp)
VALUES (seq_empleado.NEXTVAL, '23555333-9', 'Felipe', 'Sanhueza', 'Torres', DATE '2024-09-10', 660000, NULL, 'S', 'Administrativo', NULL, 3050, 210);

INSERT INTO empleado (id_empleado, rut_empleado, nombre_empleado, apellido_paterno, apellido_materno,
                      fecha_contratacion, sueldo_base, bono_jefatura, activo, tipo_empleado,
                      cod_empleado, cod_salud, cod_afp)
VALUES (seq_empleado.NEXTVAL, '24666777-5', 'Katherine', 'Morales', 'Campos', DATE '2024-09-25', 540000, NULL, 'S', 'Vendedor', NULL, 3060, 216);

-- Tabla VENTA
INSERT INTO venta (fecha_venta, total_venta, cod_mpago, cod_empleado) VALUES (DATE '2024-07-11', 235900, 12, 850);
INSERT INTO venta (fecha_venta, total_venta, cod_mpago, cod_empleado) VALUES (DATE '2024-08-03', 285400, 13, 853);
INSERT INTO venta (fecha_venta, total_venta, cod_mpago, cod_empleado) VALUES (DATE '2024-09-01', 475300, 11, 859);

-- Tabla VENDEDOR (comisiones)
INSERT INTO vendedor (id_empleado, comision_venta) VALUES (850, 0.12);
INSERT INTO vendedor (id_empleado, comision_venta) VALUES (853, 0.18);
INSERT INTO vendedor (id_empleado, comision_venta) VALUES (859, 0.22);


SELECT 
    e.id_empleado AS IDENTIFICADOR,
    e.nombre_empleado || ' ' || e.apellido_paterno || ' ' || e.apellido_materno AS "NOMBRE COMPLETO",
    e.sueldo_base AS SALARIO,
    e.bono_jefatura AS BONIFICACION,
    (e.sueldo_base + e.bono_jefatura) AS "SALARIO SIMULADO"
FROM empleado e
WHERE e.activo = 'S'
  AND e.bono_jefatura IS NOT NULL
ORDER BY "SALARIO SIMULADO" DESC, e.apellido_paterno DESC;



SELECT 
    e.nombre_empleado || ' ' || e.apellido_paterno || ' ' || e.apellido_materno AS EMPLEADO,
    e.sueldo_base AS SUELDO,
    (e.sueldo_base * 0.08) AS "POSIBLE AUMENTO",
    (e.sueldo_base * 1.08) AS "SUELDO SIMULADO"
FROM empleado e
WHERE e.sueldo_base BETWEEN 550000 AND 800000
ORDER BY e.sueldo_base ASC;

