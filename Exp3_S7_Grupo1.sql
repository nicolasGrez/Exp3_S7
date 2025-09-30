SHOW USER;

CREATE TABLE REGION( 
id_region NUMBER(2) GENERATED ALWAYS AS IDENTITY
(START WITH 7 INCREMENT BY 2) PRIMARY KEY,
nombre_region VARCHAR2(25) NOT NULL
);

CREATE TABLE COMUNA ( 
id_comuna NUMBER(5),
comuna_nombre VARCHAR2(25) NOT NULL,
cod_region NUMBER(2) NOT NULL,
CONSTRAINT COMUNA_PK PRIMARY KEY (id_comuna, cod_region),
CONSTRAINT COMUNA_FK_REGION FOREIGN KEY (cod_region)
REFERENCES REGION(id_region) 
);

CREATE TABLE COMPANIA ( 
id_empresa NUMBER(2) PRIMARY KEY,
nombre_empresa VARCHAR2(25) NOT NULL,
calle VARCHAR2(25) NOT NULL,
numeracion NUMBER(5) NOT NULL, 
renta_promedio NUMBER(10) NOT NULL,
pct_aumento NUMBER(4,3) NOT NULL,
cod_comuna NUMBER(5) NOT NULL,
cod_region NUMBER(2) NOT NULL,
CONSTRAINT COMPANIA_UN_NOMBRE UNIQUE (nombre_empresa),
CONSTRAINT COMPANIA_FK_COMUNA FOREIGN KEY (cod_comuna, cod_region) 
REFERENCES COMUNA(id_comuna, cod_region) 
);

CREATE TABLE ESTADO_CIVIL (
id_estado_civil VARCHAR2(2) PRIMARY KEY,
descripcion_est_civil VARCHAR2(25) NOT NULL
);

CREATE TABLE GENERO (
id_genero VARCHAR2(3) PRIMARY KEY,
descripcion_genero VARCHAR2(25) NOT NULL
); 

CREATE TABLE PERSONAL (
rut_persona NUMBER(8) PRIMARY KEY,
dv CHAR(1) NOT NULL, 
primer_nombre VARCHAR2(25) NOT NULL,
segundo_nombre VARCHAR2(25),
primer_apellido VARCHAR2(25) NOT NULL,
segundo_apellido VARCHAR2(25),
fecha_nacimiento DATE,
calle VARCHAR2(100),
numeracion NUMBER(5),
telefono VARCHAR2(12),
celular VARCHAR2(12),
cod_comuna NUMBER(5),
cod_region NUMBER(2),
id_empresa NUMBER(2),
id_estado_civil VARCHAR2(2), 
id_genero VARCHAR2(3),
encargado_rut NUMBER(8),
CONSTRAINT PERSONAL_FK_COMPANIA FOREIGN KEY (id_empresa)
REFERENCES COMPANIA(id_empresa), 
CONSTRAINT PERSONAL_FK_COMUNA FOREIGN KEY (cod_comuna, cod_region)
REFERENCES COMUNA(id_comuna, cod_region), 
CONSTRAINT PERSONAL_FK_ESTADO_CIVIL FOREIGN KEY (id_estado_civil)
REFERENCES ESTADO_CIVIL(id_estado_civil), 
CONSTRAINT PERSONAL_FK_GENERO FOREIGN KEY (id_genero) 
REFERENCES GENERO(id_genero),
CONSTRAINT PERSONAL_PERSONAL_FK FOREIGN KEY (encargado_rut)
REFERENCES PERSONAL(rut_persona)

);
ALTER TABLE PERSONAL
ADD (email VARCHAR2(100));

ALTER TABLE PERSONAL
ADD CONSTRAINT PERSONAL_UQ_EMAIL UNIQUE (email);

ALTER TABLE PERSONAL 
ADD CONSTRAINT PERSONAL_CK_DV CHECK (dv IN ('0','1','2','3','4','5','6','7','8','9','K'));

ALTER TABLE PERSONAL ADD 
(sueldo NUMBER(10));

ALTER TABLE PERSONAL
ADD CONSTRAINT PERSONAL_CK_SUELDO CHECK (sueldo >= 450000);

CREATE TABLE TITULO ( 
id_titulo VARCHAR2(3) PRIMARY KEY,
descripcion_titulo VARCHAR2(60) NOT NULL 
); 

CREATE TABLE TITULACION ( 
cod_titulo VARCHAR2(3), 
persona_rut NUMBER(8),
fecha_titulacion DATE,
CONSTRAINT TITULACION_PK PRIMARY KEY (cod_titulo, persona_rut),
CONSTRAINT TITULACION_FK_PERSONAL FOREIGN KEY (persona_rut)
REFERENCES PERSONAL(rut_persona),
CONSTRAINT TITULACION_FK_TITULO FOREIGN KEY (cod_titulo) 
REFERENCES TITULO(id_titulo) 
); 

CREATE TABLE IDIOMA (
id_idioma NUMBER(3) GENERATED ALWAYS AS IDENTITY 
(START WITH 25 INCREMENT BY 3) PRIMARY KEY,
nombre_idioma VARCHAR2(30) NOT NULL
);

CREATE TABLE DOMINIO ( 
id_idioma NUMBER(3),
persona_rut NUMBER(8),
nivel VARCHAR2(25),
CONSTRAINT DOMINIO_PK PRIMARY KEY (id_idioma, persona_rut),
CONSTRAINT DOMINIO_FK_IDIOMA FOREIGN KEY (id_idioma)
REFERENCES IDIOMA(id_idioma), 
CONSTRAINT DOMINIO_FK_PERSONAL FOREIGN KEY (persona_rut)
REFERENCES PERSONAL(rut_persona) );

INSERT INTO IDIOMA (nombre_idioma) VALUES ('Ingles');
INSERT INTO IDIOMA (nombre_idioma) VALUES ('Chino'); 
INSERT INTO IDIOMA (nombre_idioma) VALUES ('Aleman'); 
INSERT INTO IDIOMA (nombre_idioma) VALUES ('Español');
INSERT INTO IDIOMA (nombre_idioma) VALUES ('Frances');

INSERT INTO REGION (nombre_region) VALUES ('ARICA Y PARINACOTA');
INSERT INTO REGION (nombre_region) VALUES ('METROPOLITANA');
INSERT INTO REGION (nombre_region) VALUES ('LA ARAUCANIA');

CREATE SEQUENCE SEQ_COMUNA
START WITH 1101 
INCREMENT BY 6 
NOCACHE;

INSERT INTO COMUNA (id_comuna, comuna_nombre, cod_region)
VALUES (SEQ_COMUNA.NEXTVAL, 'Arica', 7);
INSERT INTO COMUNA (id_comuna, comuna_nombre, cod_region)
VALUES (SEQ_COMUNA.NEXTVAL, 'Santiago', 9);
INSERT INTO COMUNA (id_comuna, comuna_nombre, cod_region)
VALUES (SEQ_COMUNA.NEXTVAL, 'Temuco', 11);

CREATE SEQUENCE SEQ_COMPANIA
START WITH 10 
INCREMENT BY 5
NOCACHE;

INSERT INTO COMPANIA (id_empresa, nombre_empresa, calle, numeracion, renta_promedio, pct_aumento, cod_comuna, cod_region)
VALUES (SEQ_COMPANIA.NEXTVAL, 'CyRojas', 'Amapolas', 506, 1857000, 0.05, 1101, 7);
INSERT INTO COMPANIA (id_empresa, nombre_empresa, calle, numeracion, renta_promedio, pct_aumento, cod_comuna, cod_region)
VALUES (SEQ_COMPANIA.NEXTVAL, 'SentY', 'Los Alamos', 586, 1357000, 0.025, 1107, 9);
INSERT INTO COMPANIA (id_empresa, nombre_empresa, calle, numeracion, renta_promedio, pct_aumento, cod_comuna, cod_region)
VALUES (SEQ_COMPANIA.NEXTVAL, 'Praxia LTDA', 'Las Camelias', 4535, 857000, 0.033, 1113, 11);
INSERT INTO COMPANIA (id_empresa, nombre_empresa, calle, numeracion, renta_promedio, pct_aumento, cod_comuna, cod_region)
VALUES (SEQ_COMPANIA.NEXTVAL, 'STIC SPA', 'FLORES S.A.', 4537, 857000, NULL, 1101, 7);
INSERT INTO COMPANIA (id_empresa, nombre_empresa, calle, numeracion, renta_promedio, pct_aumento, cod_comuna, cod_region)
VALUES (SEQ_COMPANIA.NEXTVAL, 'SANTANA LTDA', 'AVDA VIC. MACKENA', 2020, 857000, 0.015, 1107, 9);
INSERT INTO COMPANIA (id_empresa, nombre_empresa, calle, numeracion, renta_promedio, pct_aumento, cod_comuna, cod_region)
VALUES (SEQ_COMPANIA.NEXTVAL, 'FLORES Y ASOCIADOS', 'PEDRO VITORRE', 586, 1857000, 0.021, 1113, 11); 
INSERT INTO COMPANIA (id_empresa, nombre_empresa, calle, numeracion, renta_promedio, pct_aumento, cod_comuna, cod_region)
VALUES (SEQ_COMPANIA.NEXTVAL, 'FRIENDS P. S. A', 'SUECIA', 506, 857000, 0.015, 1101, 7);

