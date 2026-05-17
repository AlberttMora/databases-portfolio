CREATE DATABASE IF NOT EXISTS aeropuerto;
USE aeropuerto;
CREATE TABLE IF NOT EXISTS tipo(
	modelo VARCHAR(10) PRIMARY KEY,
    capacidad INT,
    peso INT
);
CREATE TABLE IF NOT EXISTS avion(
	matricula  VARCHAR(10) PRIMARY KEY,
    color VARCHAR(15),
    tipo_modelo VARCHAR(10),
    FOREIGN KEY (tipo_modelo)
    REFERENCES tipo(modelo)
    ON UPDATE RESTRICT #no deja actualizar l allave 
    ON DELETE RESTRICT #no deja eliminar si tiene relacion 
);
CREATE TABLE IF NOT EXISTS hangar(
	numero INT PRIMARY KEY AUTO_INCREMENT,
    capacidad INT,
    localizacion VARCHAR(20)
);
CREATE TABLE IF NOT EXISTS almacena(
	avion_matricula VARCHAR(10),
    hangar_numero INT,
    PRIMARY KEY(avion_matricula, hangar_numero),
    FOREIGN KEY (avion_matricula)
    REFERENCES avion(matricula)
    ON DELETE CASCADE #elimina en casacada 
    ON UPDATE CASCADE, #puede actualizar la clave 
    FOREIGN KEY (hangar_numero)
    REFERENCES hangar(numero)
    ON DELETE CASCADE #elimina lso relacionados
    ON UPDATE CASCADE #puede actualizar la tabla 
);
CREATE TABLE IF NOT EXISTS personas(
	cedula VARCHAR(9) PRIMARY KEY,
    nombre VARCHAR(45),
    telefono VARCHAR(8)
);
CREATE TABLE IF NOT EXISTS propietarios(
	cedula VARCHAR(9) PRIMARY KEY,
    FOREIGN KEY (cedula) REFERENCES personas(cedula)
);
CREATE TABLE IF NOT EXISTS empleados(
	cedula VARCHAR(9) PRIMARY KEY,
    turno VARCHAR(10),
    salario DECIMAL(0),
    FOREIGN KEY (cedula) REFERENCES personas(cedula)
);
CREATE TABLE IF NOT EXISTS pilotos(
	cedula VARCHAR(9) PRIMARY KEY,
    num_licencia VARCHAR(10),
    restricciones VARCHAR(50),
    FOREIGN KEY (cedula) REFERENCES personas(cedula)
);
CREATE TABLE IF NOT EXISTS pilotea(
	pilotos_cedula VARCHAR(9),
    avion_matricula VARCHAR(10),
    PRIMARY KEY (pilotos_cedula, avion_matricula),
    FOREIGN KEY(pilotos_cedula) REFERENCES pilotos(cedula),
    FOREIGN KEY (avion_matricula) REFERENCES avion(matricula)
);
CREATE TABLE IF NOT EXISTS posee(
	propietarios_cedula VARCHAR(9),
    avion_matricula VARCHAR(10),
    PRIMARY KEY(propietarios_cedula,avion_matricula),
    FOREIGN KEY (propietarios_cedula) REFERENCES propietarios(cedula),
    FOREIGN KEY (avion_matricula) REFERENCES avion(matricula)
);
CREATE TABLE IF NOT EXISTS trabaja(
	empleados_cedula VARCHAR(9),
    tipo_modelo VARCHAR(10),
    PRIMARY KEY (empleados_cedula, tipo_modelo),
    FOREIGN KEY(empleados_cedula) REFERENCES empleados(cedula),
    FOREIGN KEY (tipo_modelo) REFERENCES tipo(modelo)
);