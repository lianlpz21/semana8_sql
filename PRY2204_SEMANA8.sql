-- PAIS
CREATE TABLE PAIS (
    id_pais NUMBER(5) GENERATED ALWAYS AS IDENTITY START WITH 9 INCREMENT BY 3,
    nom_pais VARCHAR2(30) NOT NULL,
    CONSTRAINT PAIS_PK PRIMARY KEY (id_pais)
);

-- CIUDAD
CREATE TABLE CIUDAD (
    id_ciudad NUMBER(3) NOT NULL,
    nom_ciudad VARCHAR2(70) NOT NULL,
    cod_pais NUMBER(5) NOT NULL,
    CONSTRAINT CIUDAD_PK PRIMARY KEY (id_ciudad),
    CONSTRAINT CIUDAD_FK_PAIS FOREIGN KEY (cod_pais) REFERENCES PAIS(id_pais)
);

-- SUCURSAL
CREATE TABLE SUCURSAL (
    id_sucursal CHAR(3) NOT NULL,
    nom_sucursal VARCHAR2(20) NOT NULL,
    calle VARCHAR2(27) NOT NULL,
    num_calle NUMBER(4) NOT NULL,
    cod_ciudad NUMBER(3) NOT NULL,
    CONSTRAINT SUCURSAL_PK PRIMARY KEY (id_sucursal),
    CONSTRAINT SUCURSAL_FK_CIUDAD FOREIGN KEY (cod_ciudad) REFERENCES CIUDAD(id_ciudad)
);

-- MARCA
CREATE TABLE MARCA (
    id_marca NUMBER(2) NOT NULL,
    descripcion VARCHAR2(20) NOT NULL,
    CONSTRAINT MARCA_PK PRIMARY KEY (id_marca)
);

-- MODELO
CREATE TABLE MODELO (
    id_modelo NUMBER(5) NOT NULL,
    marca_id NUMBER(2) NOT NULL,
    descripcion VARCHAR2(20) NOT NULL,
    CONSTRAINT MODELO_PK PRIMARY KEY (id_modelo, marca_id),
    CONSTRAINT MODELO_FK_MARCA FOREIGN KEY (marca_id) REFERENCES MARCA(id_marca)
);

-- TIPO_AUTOMOVIL
CREATE TABLE TIPO_AUTOMOVIL (
    id_tipo CHAR(3) NOT NULL,
    descripcion VARCHAR2(23) NOT NULL,
    CONSTRAINT TIPO_AUTOMOVIL_PK PRIMARY KEY (id_tipo)
);

-- CLIENTE
CREATE TABLE CLIENTE (
    rut NUMBER(8) NOT NULL,
    dv CHAR(1) NOT NULL,
    pnombre VARCHAR2(20) NOT NULL,
    snombre VARCHAR2(20),
    apaterno VARCHAR2(20) NOT NULL,
    amaterno VARCHAR2(20),
    telefono VARCHAR2(12),
    email VARCHAR2(40),
    tipo_cli CHAR(1) NOT NULL,
    CONSTRAINT CLIENTE_PK PRIMARY KEY (rut),
    CONSTRAINT CLIENTE_UQ_EMAIL UNIQUE (email),
    CONSTRAINT CLIENTE_CHK_DV CHECK (dv IN ('0','1','2','3','4','5','6','7','8','9','K'))
);

-- ESTANDAR
CREATE TABLE ESTANDAR (
    cl_rut NUMBER(8) NOT NULL,
    puntaje_fidelidad NUMBER(10) NOT NULL,
    CONSTRAINT ESTANDAR_PK PRIMARY KEY (cl_rut),
    CONSTRAINT ESTANDAR_FK_CLIENTE FOREIGN KEY (cl_rut) REFERENCES CLIENTE(rut)
);

-- PREMIUM
CREATE TABLE PREMIUM (
    cl_rut NUMBER(8) NOT NULL,
    pecos_clientes NUMBER(13) NOT NULL,
    monto_credito NUMBER(13) NOT NULL,
    CONSTRAINT PREMIUM_PK PRIMARY KEY (cl_rut),
    CONSTRAINT PREMIUM_FK_CLIENTE FOREIGN KEY (cl_rut) REFERENCES CLIENTE(rut)
);

-- AUTOMOVIL
CREATE TABLE AUTOMOVIL (
    patente CHAR(8) NOT NULL,
    anno NUMBER(4) NOT NULL,
    cant_pje_tas NUMBER(1) NOT NULL,
    km NUMBER(5) NOT NULL,
    color VARCHAR2(30) NOT NULL,
    cod_tipo CHAR(3) NOT NULL,
    cod_modelo NUMBER(5) NOT NULL,
    cod_marca NUMBER(2) NOT NULL,
    cl_rut NUMBER(8) NOT NULL,
    CONSTRAINT AUTOMOVIL_PK PRIMARY KEY (patente),
    CONSTRAINT AUTOMOVIL_FK_CLIENTE FOREIGN KEY (cl_rut) REFERENCES CLIENTE(rut),
    CONSTRAINT AUTOMOVIL_FK_MODELO FOREIGN KEY (cod_modelo, cod_marca) REFERENCES MODELO(id_modelo, marca_id),
    CONSTRAINT AUTOMOVIL_FK_TIPO FOREIGN KEY (cod_tipo) REFERENCES TIPO_AUTOMOVIL(id_tipo)
);

-- MECANICO
CREATE TABLE MECANICO (
    cod_mecanico NUMBER(5) GENERATED ALWAYS AS IDENTITY START WITH 460 INCREMENT BY 7,
    pnombre VARCHAR2(20) NOT NULL,
    snombre VARCHAR2(20),
    apaterno VARCHAR2(20) NOT NULL,
    amaterno VARCHAR2(20) NOT NULL,
    bono_jefatura NUMBER(10),
    sueldo NUMBER(10) NOT NULL,
    monto_impuestos NUMBER(10) NOT NULL,
    cod_supervisor NUMBER(5),
    CONSTRAINT MECANICO_PK PRIMARY KEY (cod_mecanico),
    CONSTRAINT MECANICO_FK_MECANICO FOREIGN KEY (cod_supervisor) REFERENCES MECANICO(cod_mecanico),
    CONSTRAINT MECANICO_CHK_SUELDO CHECK (sueldo >= 510000)
);

-- MANTENCION
CREATE TABLE MANTENCION (
    num_mantencion NUMBER(4) NOT NULL,
    cod_sucursal CHAR(3) NOT NULL,
    fecha_ingreso DATE NOT NULL,
    fecha_salida DATE,
    patente_auto CHAR(8) NOT NULL,
    cod_mecanico NUMBER(5) NOT NULL,
    estado VARCHAR2(15) NOT NULL,
    CONSTRAINT MANTENCION_PK PRIMARY KEY (num_mantencion, cod_sucursal),
    CONSTRAINT MANT_FK_AUTOMOVIL FOREIGN KEY (patente_auto) REFERENCES AUTOMOVIL(patente),
    CONSTRAINT MANT_FK_MECANICO FOREIGN KEY (cod_mecanico) REFERENCES MECANICO(cod_mecanico),
    CONSTRAINT MANT_FK_SUCURSAL FOREIGN KEY (cod_sucursal) REFERENCES SUCURSAL(id_sucursal),
    CONSTRAINT MANT_CHK_ESTADO CHECK (estado IN ('Reserva','Ingresado','Entregado','Anulado'))
);

-- SERVICIO
CREATE TABLE SERVICIO (
    id_servicio NUMBER(5) NOT NULL,
    descripcion VARCHAR2(100) NOT NULL,
    costo NUMBER(7) NOT NULL,
    CONSTRAINT SERVICIO_PK PRIMARY KEY (id_servicio)
);

-- DETALLE_SERVICIO
CREATE TABLE DETALLE_SERVICIO (
    mantencion_num NUMBER(4) NOT NULL,
    cod_sucursal CHAR(3) NOT NULL,
    cod_servicio NUMBER(5) NOT NULL,
    descuento_serv NUMBER(4,3),
    cantidad NUMBER(5) NOT NULL,
    CONSTRAINT DETALLE_SERVICIO_PK PRIMARY KEY (mantencion_num, cod_sucursal, cod_servicio),
    CONSTRAINT DET_SERV_FK_MANTENCION FOREIGN KEY (mantencion_num, cod_sucursal) REFERENCES MANTENCION(num_mantencion, cod_sucursal),
    CONSTRAINT DET_SERV_FK_SERVICIO FOREIGN KEY (cod_servicio) REFERENCES SERVICIO(id_servicio)
);


-- PAIS
INSERT INTO PAIS (nom_pais) VALUES ('Chile');
INSERT INTO PAIS (nom_pais) VALUES ('Peru');
INSERT INTO PAIS (nom_pais) VALUES ('Colombia');

-- CIUDAD
INSERT INTO CIUDAD (id_ciudad, nom_ciudad, cod_pais) VALUES (165, 'Santiago', 9);
INSERT INTO CIUDAD (id_ciudad, nom_ciudad, cod_pais) VALUES (170, 'Lima', 12);
INSERT INTO CIUDAD (id_ciudad, nom_ciudad, cod_pais) VALUES (175, 'Bogota', 15);

-- SUCURSAL
INSERT INTO SUCURSAL VALUES ('S01', 'Providencia', 'Av. A. Varas', 234, 165);
INSERT INTO SUCURSAL VALUES ('S02', 'Las 4 esquinas', 'Av. Latina', 669, 170);
INSERT INTO SUCURSAL VALUES ('S03', 'El Cafetero', 'Av. El Faro', 900, 175);

-- MARCA
INSERT INTO MARCA VALUES (1, 'Toyota');
INSERT INTO MARCA VALUES (2, 'Chevrolet');

-- MODELO
INSERT INTO MODELO VALUES (1, 1, 'Corolla');
INSERT INTO MODELO VALUES (2, 2, 'Spark');

-- TIPO_AUTOMOVIL
INSERT INTO TIPO_AUTOMOVIL VALUES ('SED', 'Sedan');
INSERT INTO TIPO_AUTOMOVIL VALUES ('SUV', 'SUV');
INSERT INTO TIPO_AUTOMOVIL VALUES ('HAT', 'Hatchback');

-- CLIENTE
INSERT INTO CLIENTE VALUES (12345678,'9','Juan',NULL,'Perez','Lopez',NULL,NULL,'E');
INSERT INTO CLIENTE VALUES (23456789,'K','Maria',NULL,'Gonzalez','Rojas',NULL,NULL,'P');
INSERT INTO CLIENTE VALUES (34567890,'5','Carlos',NULL,'Fuentes','Mora',NULL,NULL,'E');
INSERT INTO CLIENTE VALUES (45678901,'2','Ana',NULL,'Herrera','Silva',NULL,NULL,'P');
INSERT INTO CLIENTE VALUES (56789012,'7','Luis',NULL,'Munoz','Castro',NULL,NULL,'E');

-- ESTANDAR
INSERT INTO ESTANDAR VALUES (12345678, 50);
INSERT INTO ESTANDAR VALUES (34567890, 70);

-- PREMIUM
INSERT INTO PREMIUM VALUES (23456789, 150, 500000);
INSERT INTO PREMIUM VALUES (45678901, 300, 750000);

-- AUTOMOVIL
INSERT INTO AUTOMOVIL VALUES ('ABCD01  ',2020,5,50000,'Blanco','SED',1,1,12345678);
INSERT INTO AUTOMOVIL VALUES ('EFGH02  ',2019,5,80000,'Rojo','SUV',1,1,23456789);
INSERT INTO AUTOMOVIL VALUES ('IJKL03  ',2021,5,30000,'Azul','HAT',2,2,34567890);
INSERT INTO AUTOMOVIL VALUES ('MNOP04  ',2018,5,90000,'Negro','SED',2,2,45678901);
INSERT INTO AUTOMOVIL VALUES ('QRST05  ',2022,5,20000,'Gris','SUV',1,1,56789012);

-- MECANICO
INSERT INTO MECANICO (pnombre,snombre,apaterno,amaterno,bono_jefatura,sueldo,monto_impuestos,cod_supervisor) 
VALUES ('Jorge','Pablo','Soto','Sierpe',5400000,2759000,223580,NULL);
INSERT INTO MECANICO (pnombre,snombre,apaterno,amaterno,bono_jefatura,sueldo,monto_impuestos,cod_supervisor) 
VALUES ('Pedro','Jose','Manriquez','Corral',NULL,759000,23980,NULL);

-- MANTENCION
INSERT INTO MANTENCION VALUES (101,'S01',TO_DATE('12-04-2023','DD-MM-YYYY'),NULL,'ABCD01  ',460,'Reserva');
INSERT INTO MANTENCION VALUES (102,'S02',TO_DATE('21-02-2023','DD-MM-YYYY'),TO_DATE('21-02-2023','DD-MM-YYYY'),'EFGH02  ',467,'Entregado');

-- SERVICIO
INSERT INTO SERVICIO VALUES (400,'Cambio Luces',45000);
INSERT INTO SERVICIO VALUES (402,'Desabolladura',67000);

-- DETALLE_SERVICIO
INSERT INTO DETALLE_SERVICIO VALUES (101,'S01',400,NULL,1);
INSERT INTO DETALLE_SERVICIO VALUES (102,'S02',402,0.1,2);

COMMIT;


-- INFORME 1: Rebaja de impuestos
SELECT
    cod_mecanico AS "ID MECANICO",
    pnombre || ' ' || apaterno AS "NOMBRE MECANICO",
    sueldo AS "SALARIO",
    monto_impuestos AS "IMPUESTO ACTUAL",
    monto_impuestos * 0.8 AS "IMPUESTO REBAJADO",
    sueldo - (monto_impuestos * 0.8) AS "SUELDO CON REBAJA IMPUESTOS"
FROM MECANICO
WHERE bono_jefatura IS NULL
  AND monto_impuestos < 40000
ORDER BY monto_impuestos DESC,
         apaterno ASC;

-- INFORME 2: Ajuste salarial 5%
SELECT
    cod_mecanico AS "IDENTIFICADOR",
    pnombre || ' ' || NVL(snombre,'') || ' ' || apaterno AS "MECANICO",
    sueldo AS "SALARIO ACTUAL",
    sueldo * 0.05 AS "AJUSTE",
    sueldo + (sueldo * 0.05) AS "SUELDO_REAJUSTADO"
FROM MECANICO
WHERE (sueldo BETWEEN 600000 AND 900000)
   OR cod_supervisor IS NULL
ORDER BY sueldo ASC,
         pnombre || ' ' || NVL(snombre,'') || ' ' || apaterno DESC;