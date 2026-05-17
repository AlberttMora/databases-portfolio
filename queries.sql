USE aeropuerto;
-- Aviones y su ubicación. Listar matricula, modelo y locacion de
-- todos los aviones, uniendo AVION ↔ TIPO ↔ HANGAR. Ordena por 
-- modelo ascendente y, a iguales, por matricula.
SELECT matricula,modelo, localización
FROM aviones a 
INNER JOIN tipos t ON a.tipo_modelo=t.modelo
INNER JOIN almacena al ON a.matricula=al.avion_matricula
INNER JOIN hangares h ON al.hangar_numero=h.numero
ORDER BY modelo ASC,matricula ASC;

-- Mostrar por cada modelo de avión la cantidad de aviones 
-- (total_aviones). Incluir solo modelos con al menos 2 aviones.
-- Ordena total_aviones desc.
SELECT tipo_modelo,count(*) as Cantidad FROM aviones
GROUP BY tipo_modelo
HAVING Cantidad>=2
ORDER BY Cantidad DESC;

-- Para cada hangar, mostrar codigo, locacion, capacidad y la
-- cantidad de aviones estacionados (ocupacion).
SELECT numero,capacidad,localización,
count(a.avion_matricula) as Cantidad 
FROM hangares h 
INNER JOIN almacena a ON h.numero=a.hangar_numero
GROUP BY numero,capacidad,localización;

-- Listar cedula, nombre del propietario y el número de aviones
-- que posee (cantidad). Ordena por cantidad desc y luego nombre. 

SELECT p.cedula, pe.nombre,
COUNT(po.avion_matricula) AS cantidad
FROM propietarios p
INNER JOIN personas pe ON p.cedula    = pe.cedula
INNER JOIN posee    po ON p.cedula    = po.propietario_cedula
GROUP BY p.cedula, pe.nombre
ORDER BY cantidad DESC, pe.nombre ASC;

-- Listar matricula, modelo y locacion de los aviones que no 
-- tienen registros en PROPIEDAD_DE.

SELECT a.matricula, t.modelo, h.localización
FROM aviones a
INNER JOIN tipos     t  ON a.tipo_modelo    = t.modelo
INNER JOIN almacena  al ON a.matricula      = al.avion_matricula
INNER JOIN hangares  h  ON al.hangar_numero = h.numero
WHERE a.matricula NOT IN (SELECT avion_matricula FROM posee);

-- Listar cedula, nombre, licencia, restricciones de todos los
-- pilotos y, si pilotean algún avión, también la matricula y 
-- modelo. Debe aparecer todo piloto (aunque no pilotee)

SELECT pi.cedula, pe.nombre, pi.num_licenciado AS licencia, pi.restricciones, a.matricula AS avion_matricula, t.modelo AS avion_modelo
FROM pilotos pi
INNER JOIN personas  pe ON pi.cedula         = pe.cedula
LEFT  JOIN pilotea   pl ON pi.cedula         = pl.piloto_cedula
LEFT  JOIN aviones   a  ON pl.avion_matricula = a.matricula
LEFT  JOIN tipos     t  ON a.tipo_modelo      = t.modelo;

-- Listar cedula, nombre, turno, salario y la cantidad de aviones
-- a los que está asignado cada empleado según TRABAJA. Mostrar solo 
-- quienes trabajan en 2 o más aviones.

SELECT e.cedula, pe.nombre, e.turno, e.salario,
COUNT(tr.avion_matricula) AS cantidad_aviones
FROM empleados e
INNER JOIN personas  pe ON e.cedula          = pe.cedula
INNER JOIN trabaja   tr ON e.cedula          = tr.empleado_cedula
GROUP BY e.cedula, pe.nombre, e.turno, e.salario
HAVING cantidad_aviones >= 2;

-- Listar personas que son empleado y piloto 
-- a la vez. Mostrar cedula, nombre, salario, turno, licencia y restricciones.

SELECT pe.cedula, pe.nombre, e.salario, e.turno, pi.num_licenciado AS licencia, pi.restricciones
FROM personas pe
INNER JOIN empleados e  ON pe.cedula = e.cedula
INNER JOIN pilotos   pi ON pe.cedula = pi.cedula;

-- Listar matricula, modelo, peso de los aviones
-- cuyo tipo pertenece a los 3 modelos más pesados 

SELECT a.matricula, t.modelo, t.peso
FROM aviones a
INNER JOIN tipos t ON a.tipo_modelo = t.modelo
INNER JOIN (
    SELECT modelo
    FROM tipos
    ORDER BY peso DESC
    LIMIT 3
) AS top3 ON t.modelo = top3.modelo;
 
-- Para cada propietario, mostrar solo su avión con la fecha de propiedad
-- más reciente (por propietario). Resultado: cedula, nombre, avion, fecha. 
-- No Use ROW_NUMBER()

SELECT po.propietario_cedula AS cedula, pe.nombre, po.avion_matricula AS avion, po.fecha_posesion AS fecha
FROM posee po
INNER JOIN personas pe ON po.propietario_cedula = pe.cedula
WHERE po.fecha_posesion = (
    SELECT MAX(po2.fecha_posesion)
    FROM posee po2
    WHERE po2.propietario_cedula = po.propietario_cedula
);


