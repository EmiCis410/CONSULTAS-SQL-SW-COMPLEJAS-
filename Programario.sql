CREATE DATABASE bd_programario;
USE bd_programario;
CREATE TABLE fabricante(
id_fab INTEGER PRIMARY KEY,
nombre VARCHAR(50),
pais VARCHAR(30)
);
CREATE TABLE programa(
codigo INTEGER PRIMARY KEY,
nombre VARCHAR(50),
version VARCHAR(50)
);
CREATE TABLE comercio(
cif INTEGER PRIMARY KEY,
nombre VARCHAR(50),
ciudad VARCHAR(50)
);
CREATE TABLE cliente(
dni INTEGER PRIMARY KEY,
nombre VARCHAR(50),
edad INTEGER
);
CREATE TABLE desarrolla(
id_fab INTEGER,
codigo INTEGER,
PRIMARY KEY (id_fab, codigo),
FOREIGN KEY (id_fab) REFERENCES fabricante(id_fab),
FOREIGN KEY (codigo) REFERENCES programa(codigo)
);

CREATE TABLE distribuye(
cif INTEGER,
codigo INTEGER,
cantidad INTEGER,
PRIMARY KEY (cif, codigo),
FOREIGN KEY (cif) REFERENCES comercio(cif),
FOREIGN KEY (codigo) REFERENCES programa(codigo)
);
CREATE TABLE registra(
cif INTEGER,
dni INTEGER,
codigo INTEGER,
medio VARCHAR(20),
PRIMARY KEY (cif, dni, codigo),
FOREIGN KEY (cif) REFERENCES comercio(cif),
FOREIGN KEY (dni) REFERENCES cliente(dni),
FOREIGN KEY (codigo) REFERENCES programa(codigo)
);
INSERT INTO fabricante VALUES (1,'Oracle','Estados Unidos');
INSERT INTO fabricante VALUES (2,'Microsoft','Estados Unidos');
INSERT INTO fabricante VALUES (3,'IBM','Estados Unidos');
INSERT INTO fabricante VALUES (4,'Dinamic','España');
INSERT INTO fabricante VALUES (5,'Borland','Estados Unidos');
INSERT INTO fabricante VALUES (6,'Symantec','Estados Unidos');
INSERT INTO programa VALUES (1,'Application Server','9i');
INSERT INTO programa VALUES (2,'Oracle Database','8i');
INSERT INTO programa VALUES (3,'Database','9i');
INSERT INTO programa VALUES (4,'Database','10g');
INSERT INTO programa VALUES (5,'Developer','6i');
INSERT INTO programa VALUES (6,'Access','97');
INSERT INTO programa VALUES (7,'Access','2000');
INSERT INTO programa VALUES (8,'Access','XP');
INSERT INTO programa VALUES (9,'Windows','98');
INSERT INTO programa VALUES (10,'Windows','XP Professional');
INSERT INTO programa VALUES (11,'Windows','XP Home Edition');

INSERT INTO programa VALUES (12,'Windows','2003 Server');
INSERT INTO programa VALUES (13,'Norton Internet Security','2004');
INSERT INTO programa VALUES (14,'Freddy Hardest',NULL);
INSERT INTO programa VALUES (15,'Paradox','2');
INSERT INTO programa VALUES (16,'C++ Builder','5.5');
INSERT INTO programa VALUES (17,'DB/2','2.0');
INSERT INTO programa VALUES (18,'OS/2','1.0');
INSERT INTO programa VALUES (19,'JBuilder','X');
INSERT INTO programa VALUES (20,'La prisión','1.0');
INSERT INTO comercio VALUES (1,'El Corte Inglés','Sevilla');
INSERT INTO comercio VALUES (2,'El Corte Inglés','Madrid');
INSERT INTO comercio VALUES (3,'Jump','Valencia');
INSERT INTO comercio VALUES (4,'Centro Mail','Sevilla');
INSERT INTO comercio VALUES (5,'FNAC','Barcelona');
INSERT INTO cliente VALUES (1,'Pepe Pérez',45);
INSERT INTO cliente VALUES (2,'Juan González',45);
INSERT INTO cliente VALUES (3,'María Gómez',33);
INSERT INTO cliente VALUES (4,'Javier Casado',18);
INSERT INTO cliente VALUES (5,'Nuria Sánchez',29);
INSERT INTO cliente VALUES (6,'Antonio Navarro',58);
INSERT INTO desarrolla VALUES (1,1);
INSERT INTO desarrolla VALUES (1,2);
INSERT INTO desarrolla VALUES (1,3);
INSERT INTO desarrolla VALUES (1,4);
INSERT INTO desarrolla VALUES (1,5);
INSERT INTO desarrolla VALUES (2,6);
INSERT INTO desarrolla VALUES (2,7);
INSERT INTO desarrolla VALUES (2,8);
INSERT INTO desarrolla VALUES (2,9);
INSERT INTO desarrolla VALUES (2,10);
INSERT INTO desarrolla VALUES (2,11);
INSERT INTO desarrolla VALUES (2,12);
INSERT INTO desarrolla VALUES (6,13);
INSERT INTO desarrolla VALUES (4,14);
INSERT INTO desarrolla VALUES (5,15);

INSERT INTO desarrolla VALUES (5,16);
INSERT INTO desarrolla VALUES (3,17);
INSERT INTO desarrolla VALUES (3,18);
INSERT INTO desarrolla VALUES (5,19);
INSERT INTO desarrolla VALUES (4,20);
INSERT INTO distribuye VALUES (1,1,10);
INSERT INTO distribuye VALUES (1,2,11);
INSERT INTO distribuye VALUES (1,6,5);
INSERT INTO distribuye VALUES (1,7,3);
INSERT INTO distribuye VALUES (1,10,5);
INSERT INTO distribuye VALUES (1,13,7);
INSERT INTO distribuye VALUES (2,1,6);
INSERT INTO distribuye VALUES (2,2,6);
INSERT INTO distribuye VALUES (2,6,4);
INSERT INTO distribuye VALUES (2,7,7);
INSERT INTO distribuye VALUES (3,10,8);
INSERT INTO distribuye VALUES (3,13,5);
INSERT INTO distribuye VALUES (4,14,3);
INSERT INTO distribuye VALUES (4,20,6);
INSERT INTO distribuye VALUES (5,15,8);
INSERT INTO distribuye VALUES (5,16,2);
INSERT INTO distribuye VALUES (5,17,3);
INSERT INTO distribuye VALUES (5,19,6);
INSERT INTO distribuye VALUES (5,8,8);
INSERT INTO registra VALUES (1,1,1,'Internet');
INSERT INTO registra VALUES (1,3,4,'Tarjeta postal');
INSERT INTO registra VALUES (4,2,10,'Teléfono');
INSERT INTO registra VALUES (4,1,10,'Tarjeta postal');
INSERT INTO registra VALUES (5,2,12,'Internet');
INSERT INTO registra VALUES (2,4,15,'Internet');

--1. Averigua el DNI de todos los clientes.
select DNI from cliente

--2. Consulta todos los datos de todos los programas.
select * from programa

--3. Obtén un listado con los nombres de todos los programas.
select nombre from programa

--4. Genera una lista con todos los comercios.
select * from comercio

/*5. Genera una lista de las ciudades con establecimientos donde se venden programas, sin
que aparezcan valores duplicados (utiliza DISTINCT).*/
select distinct ciudad from comercio

/*6. Obtén una lista con los nombres de programas, sin que aparezcan valores duplicados
(utiliza DISTINCT).*/
select distinct nombre from programa

--7. Obtén el DNI más 4 de todos los clientes.
select DNI + 4 from cliente

--8. Haz un listado con los códigos de los programas multiplicados por 7.
select codigo*7 from programa

--9. ¿Cuáles son los programas cuyo código es inferior o igual a 10?
select * from programa where codigo < 10

--10. ¿Cuál es el programa cuyo código es 11?
select * from programa where codigo = 11

--11. ¿Qué fabricantes son de Estados Unidos?
select * from fabricante where pais like 'Estados Unidos'

--12. ¿Cuáles son los fabricantes no españoles? Utilizar el operador IN.
select * from fabricante where pais not in ('España')

--13. Obtén un listado con los códigos de las distintas versiones de Windows.
select * from programa where nombre like 'Windows'

--14. ¿En qué ciudades comercializa programas El Corte Inglés?
select ciudad from comercio where nombre like 'El corte ingles'

--15. ¿Qué otros comercios hay, además de El Corte Inglés? Utilizar el operador IN.
select * from comercio where nombre not in ('El corte ingles')

/*16. Genera una lista con los códigos de las distintas versiones de Windows y Access.
Utilizar el operador IN.*/
select codigo from programa where nombre in ('Windows','Access')

/*17. Obtén un listado que incluya los nombres de los clientes de edades comprendidas entre
10 y 25 y de los mayores de 50 años. Da una solución con BETWEEN y otra sin
BETWEEN.*/
select * from cliente where edad between 10 and 25 or edad > 50
select * from cliente where edad > 10 and edad <= 25 or edad > 50

/*18. Saca un listado con los comercios de Sevilla y Madrid. No se admiten valores
duplicados.*/
select distinct nombre from comercio where ciudad in ('Sevilla','Madrid')

--19. ¿Qué clientes terminan su nombre en la letra “o”?
select * from cliente where nombre like '%o'

--20. ¿Qué clientes terminan su nombre en la letra “o” y, además, son mayores de 30 años?
select * from cliente where nombre like '%o' and edad > 30

/*21. Obtén un listado en el que aparezcan los programas cuya versión finalice por una letra
i, o cuyo nombre comience por una A o por una W.*/
SELECT * FROM programa WHERE version LIKE '%i' OR nombre LIKE 'a%' OR nombre LIKE 'w%';

/*22. Obtén un listado en el que aparezcan los programas cuya versión finalice por una letra
i, o cuyo nombre comience por una A y termine por una S.*/
select * from programa where version like '%i' or nombre like 'a%s'

/*23. Obtén un listado en el que aparezcan los programas cuya versión finalice por una letra
i, y cuyo nombre no comience por una A.*/
select * from programa where version like '%i' or nombre not like 'a%'

--24. Obtén una lista de empresas por orden alfabético ascendente.
select * from fabricante order by nombre asc

--25. Genera un listado de empresas por orden alfabético descendente.
select * from fabricante order by nombre desc

--26. Obtén un listado de programas por orden de versión
select * from programa order by version 

--27. Genera un listado de los programas que desarrolla Oracle.
select programa.nombre, version from fabricante, programa, desarrolla where
fabricante.id_fab = desarrolla.id_fab and programa.codigo = desarrolla.codigo 
and fabricante.nombre = 'Oracle'

--28. ¿Qué comercios distribuyen Windows?
select comercio.nombre from comercio, programa, distribuye where 
comercio.cif = distribuye.cif and programa.codigo = distribuye.codigo 
and programa.nombre = '	Windows'

/*29. Genera un listado de los programas y cantidades que se han distribuido a El
Corte Inglés de Madrid.*/
select programa.nombre, cantidad from programa, comercio, distribuye where 
programa.codigo = distribuye.codigo and comercio.cif = distribuye.cif 
and comercio.ciudad like 'Madrid'

--30. ¿Qué fabricante ha desarrollado Freddy Hardest?
SELECT fabricante.nombre
FROM fabricante, programa, desarrolla
WHERE programa.codigo = desarrolla.codigo
  AND desarrolla.id_fab = fabricante.id_fab
  AND programa.nombre = 'Freddy Hardest'

--31. Selecciona el nombre de los programas que se registran por Internet.
SELECT DISTINCT p.nombre FROM programa p JOIN registra r ON p.codigo = r.codigo WHERE r.medio = 'Internet'

--32. Selecciona el nombre de las personas que se registran por Internet.
SELECT DISTINCT c.nombre FROM cliente c JOIN registra r ON c.dni = r.dni WHERE r.medio = 'Internet'

--33. ¿Qué medios ha utilizado para registrarse Pepe Pérez?
SELECT DISTINCT r.medio FROM registra r JOIN cliente c ON r.dni = c.dni
WHERE c.nombre = 'Pepe Pérez'

--34. ¿Qué usuarios han optado por Internet como medio de registro?
SELECT DISTINCT c.nombre FROM cliente c JOIN registra r ON c.dni = r.dni WHERE r.medio = 'Internet';

--35. ¿Qué programas han recibido registros por tarjeta postal?
SELECT DISTINCT p.nombre FROM programa p JOIN registra r ON p.codigo = r.codigo WHERE r.medio = 'Tarjeta postal'

--36. ¿En qué localidades se han vendido productos que se han registrado por Internet?
SELECT DISTINCT co.ciudad
FROM comercio co
JOIN distribuye d ON co.cif = d.cif
JOIN registra r ON d.codigo = r.codigo
WHERE r.medio = 'Internet'

/*37. Obtén un listado de los nombres de las personas que se han registrado por Internet,
junto al nombre de los programas para los que ha efectuado el registro.*/
SELECT c.nombre AS cliente, p.nombre AS programa
FROM cliente c
JOIN registra r ON c.dni = r.dni
JOIN programa p ON p.codigo = r.codigo
WHERE r.medio = 'Internet'

/*38. Genera un listado en el que aparezca cada cliente junto al programa que ha registrado,
el medio con el que lo ha hecho y el comercio en el que lo ha adquirido.*/
SELECT c.nombre AS cliente, p.nombre AS programa, r.medio, co.nombre AS comercio
FROM cliente c
JOIN registra r ON c.dni = r.dni
JOIN programa p ON p.codigo = r.codigo
JOIN comercio co ON r.cif = co.cif

/*39. Genera un listado con las ciudades en las que se pueden obtener los productos de
Oracle.*/
SELECT DISTINCT co.ciudad
FROM comercio co
JOIN distribuye d ON co.cif = d.cif
JOIN desarrolla de ON d.codigo = de.codigo
JOIN fabricante f ON f.id_fab = de.id_fab
WHERE f.nombre = 'Oracle'

/*40. Obtén el nombre de los usuarios que han registrado el programa &quot;Paradox&quot; en su
versión &quot;2&quot;.*/
SELECT DISTINCT c.nombre
FROM cliente c
JOIN registra r ON c.dni = r.dni
JOIN programa p ON r.codigo = p.codigo
WHERE p.nombre = 'Paradox' AND p.version = '2'

--41. Nombre de aquellos fabricantes cuyo país es el mismo que &#39;Oracle&#39;. (Subconsulta).
SELECT nombre FROM fabricante WHERE pais = (SELECT pais FROM fabricante WHERE nombre = 'Oracle')

--42. Nombre de aquellos clientes que tienen la misma edad que Pepe Pérez. (Subconsulta).
SELECT nombre FROM cliente WHERE edad = (SELECT edad FROM cliente WHERE nombre = 'Pepe Pérez')

/*43. Genera un listado con los comercios que tienen su sede en la misma ciudad que tiene el
comercio &#39;Centro Mail&#39;. (Subconsulta).*/
SELECT nombre FROM comercio WHERE ciudad = (SELECT ciudad FROM comercio WHERE nombre = 'Centro Mail')

/*44. Nombre de aquellos clientes que han registrado un producto de la misma forma que el
cliente &#39;Pepe Pérez&#39;. (Subconsulta).*/
SELECT DISTINCT c.nombre
FROM cliente c JOIN registra r ON c.dni = r.dni
WHERE r.medio = (SELECT medio FROM registra r2 JOIN cliente c2 ON r2.dni = c2.dni
WHERE c2.nombre like 'Pepe Pérez')

--45. Obtener el número de programas que hay en la tabla programas.
SELECT COUNT(*) AS num_programas FROM programa

--46. Calcula el número de clientes cuya edad es mayor de 40 años.
SELECT COUNT(*) AS clientes_mayores_40 FROM cliente WHERE edad > 40

--47. Calcula el número de productos que ha vendido el establecimiento cuyo CIF es 1.
SELECT SUM(cantidad) AS total_vendidos FROM distribuye WHERE codigo = 1

--48. Calcula la media de programas que se venden cuyo código es 7.
SELECT AVG(cantidad) AS media_ventas FROM distribuye WHERE codigo = 7

--49. Calcula la mínima cantidad de programas de código 7 que se ha vendido.
SELECT MIN(cantidad) AS minimo FROM distribuye WHERE codigo = 7

--50. Calcula la máxima cantidad de programas de código 7 que se ha vendido.
SELECT MAX(cantidad) AS maximo FROM distribuye WHERE codigo = 7

--51. ¿En cuántos establecimientos se vende el programa cuyo código es 7?
SELECT COUNT(DISTINCT codigo) AS num_establecimientos FROM distribuye WHERE codigo = 7

--52. Calcular el número de registros que se han realizado por Internet.
SELECT COUNT(*) AS registros_internet FROM registra WHERE medio = 'Internet'

--53. Obtener el número total de programas que se han vendido en &#39;Sevilla&#39;.
SELECT SUM(cantidad) AS total_vendidos_sevilla
FROM distribuye d
JOIN comercio c ON d.cif = c.cif
WHERE c.ciudad = 'Sevilla'

/*54. Calcular el número total de programas que han desarrollado los fabricantes cuyo país es
&#39;Estados Unidos&#39;.*/
SELECT COUNT(*) AS total_programas
FROM desarrolla de
JOIN fabricante f ON de.id_fab = f.id_fab
WHERE f.pais = 'Estados Unidos'

/*55. Visualiza el nombre de todos los clientes en mayúscula. En el resultado de la consulta
debe aparecer también la longitud de la cadena nombre.*/
SELECT UPPER(nombre) AS nombre_mayus, LEN(nombre) AS longitud FROM cliente

--56. Con una consulta concatena los campos nombre y versión de la tabla programa.
SELECT CONCAT(nombre, ' ', version) AS nombre_completo FROM programa
