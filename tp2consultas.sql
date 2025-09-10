-- 1- Mostrar todos los empleados.
SELECT  nomEmp AS nombre_y_apellido_del_empleado
FROM empleados;

-- 2- Mostrar solo los nombres y cargos de todos los empleados.
SELECT  nomEmp AS nombre_y_apellido_del_empleado, cargoE as cargo 
FROM empleados;

-- 3- Listar los empleados cuyo salario sea mayor a 2.000.000.
SELECT  nomEmp AS nombre_y_apellido_del_empleado, cargoE as cargo  
FROM empleados 
where salEmp > 2000000;

-- 4- Mostrar los empleados que tengan comisión igual a 0.
SELECT  nomEmp AS nombre_y_apellido_del_empleado, cargoE as cargo  
FROM empleados 
where comisionE = 0;

-- 5- Listar los empleados que sean del sexo femenino (F).
SELECT  nomEmp AS nombre_y_apellido_del_empleado, cargoE as cargo  
FROM empleados 
where sexEmp = "F";

-- 6- Mostrar los empleados nacidos antes de 1980.
SELECT  nomEmp AS nombre_y_apellido_del_empleado, cargoE as cargo  
FROM empleados 
where fecNac = "1980-01-01";

-- 7- Mostrar los empleados incorporados después del año 2000.
SELECT  nomEmp AS nombre_y_apellido_del_empleado, cargoE as cargo  , fecIncorporacion as fecha_de_incorporacion
FROM empleados 
where fecIncorporacion > "2000-01-01";

-- 8- Listar los empleados que trabajen en el departamento 2000.
SELECT  nomEmp AS nombre_y_apellido_del_empleado, cargoE as cargo  
FROM empleados 
where codDepto = 2000;

-- 9- Mostrar los empleados ordenados por nombre alfabéticamente.
SELECT  nomEmp AS nombre_y_apellido_del_empleado, cargoE as cargo  
FROM empleados 
order By nomEmp asc;

-- 10- Mostrar los empleados ordenados por salario de mayor a menor.  
SELECT  nomEmp AS nombre_y_apellido_del_empleado, cargoE as cargo, salEmp as salario
FROM empleados 
order By salEmp DESC;

-- 11- Obtener el salario máximo entre todos los empleados.
SELECT  nomEmp AS nombre_y_apellido_del_empleado, cargoE as cargo, max(salEmp) as salario_maximo
FROM empleados ;

-- 12- Obtener el salario mínimo entre todos los empleados.
SELECT  nomEmp AS nombre_y_apellido_del_empleado, cargoE as cargo, min(salEmp)  as salario_minimo
FROM empleados ;

--13- Obtener el salario promedio de todos los empleados.
SELECT  avg(salEmp)  as salario_promedio
FROM empleados ;

--14- Contar cuántos empleados hay en la tabla.
SELECT COUNT(*) AS total_empleados
FROM empleados ;

-- 15- Contar cuántos empleados son hombres y cuántos son mujeres.
SELECT sexEmp , COUNT(*) AS cantidad
FROM empleados
GROUP BY sexEmp;

-- 16- Obtener el total de las comisiones pagadas.
select sum(comisionE) as comisiones_pagadas from empleados;

-- 17- Listar todos los cargos distintos existentes en la tabla.
SELECT DISTINCT cargoE
FROM empleados;

-- 18- Contar cuántos empleados tiene cada cargo.
SELECT cargoE, COUNT(*) AS cantidad_empleados
FROM empleados
GROUP BY cargoE;

-- 19- Calcular el salario promedio por cada cargo.
SELECT cargoE, AVG(salEmp) AS promedio_salario
FROM empleados
GROUP BY cargoE;

-- 20- Obtener el salario máximo por cada cargo.
select MAX(salEmp) as salario_maximo, cargoE as cargo
from empleados
GROUP by(cargoE);

-- 21- Mostrar los departamentos distintos que existen en la tabla.
SELECT DISTINCT nombreDpto as departamento from departamentoss;

-- 22- Contar cuántos empleados hay en cada departamento.
select COUNT(*) as Cantidad_de_empleados_por_departamento, codDepto as codigo_de_departamento
 from empleados
 group by codDepto;

-- 23- Mostrar el promedio de comisión por departamento.
select AVG(comisionE) as promedio_de_comision , codDepto as codigo_de_departamento 
from empleados
GROUP by codDepto;

-- 24- Mostrar los empleados cuyo nombre comience con la letra "M".
select nomEmp as nombre_y_apellido_del_empleado 
from empleados 
where nomEmp LIKE "M%" 

-- 25- Mostrar los empleados cuyo apellido sea "Rojas".
select nomEmp as nombre_y_apellido_del_empleado 
from empleados 
where nomEmp LIKE "%Rojas" ;

-- 26- Mostrar los empleados cuyo cargo contenga la palabra "Jefe".
select nomEmp as nombre_y_apellido_del_empleado , cargoE as cargo
from empleados 
where cargoE LIKE "Jefe%" ;

-- 27- Listar los empleados que tengan comisión mayor que su salario.
SELECT  nomEmp as nombre_y_apellido_del_empleado , cargoE as cargo, comisionE as comision, salEmp as salario
FROM empleados 
WHERE salEmp < comisionE;


-- 28- Mostrar los empleados cuya comisión sea entre 500.000 y 2.000.000.
SELECT  nomEmp as nombre_y_apellido_del_empleado , cargoE as cargo, comisionE as comision, salEmp as salario
FROM empleados 
WHERE  comisionE BETWEEN 500000 and 2000000 ;


-- 29- Listar los 5 empleados con mayor salario (sin subconsulta).
SELECT  nomEmp as nombre_y_apellido_del_empleado , cargoE as cargo, salEmp as salario
FROM empleados 
ORDER BY salEmp DESC
LIMIT 5;

-- 30 - Listar los 5 empleados más antiguos (ordenados por fecha de incorporación).
SELECT  nomEmp as nombre_y_apellido_del_empleado , cargoE as cargo, salEmp as salario, fecIncorporacion as fecha_de_incorporación
FROM empleados 
ORDER BY  fecIncorporacion ASC
LIMIT 5;





CREATE DATABASE  IF NOT EXISTS `empleadoss_departamentoss` /*!40100 DEFAULT CHARACTER SET utf8 COLLATE utf8_bin */;
USE `empleadoss_departamentoss`;
-- MySQL dump 10.13  Distrib 5.7.17, for Win64 (x86_64)
--
-- Host: localhost    Database: empleadoss_departamentoss
-- ------------------------------------------------------
-- Server version	5.7.17-log

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `departamentos`
--

DROP TABLE IF EXISTS `departamentoss`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `departamentos` (
  `codDepto` varchar(4) COLLATE utf8_bin NOT NULL,
  `nombreDpto` varchar(20) COLLATE utf8_bin NOT NULL,
  `ciudad` varchar(15) COLLATE utf8_bin DEFAULT NULL,
  `codDirector` varchar(12) COLLATE utf8_bin DEFAULT NULL,
  PRIMARY KEY (`codDepto`),
  KEY `FK_EmpDir` (`codDirector`),
  CONSTRAINT `FK_EmpDir` FOREIGN KEY (`codDirector`) REFERENCES `empleadoss` (`jefeID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `departamentos`
--

LOCK TABLES `departamentos` WRITE;
/*!40000 ALTER TABLE `departamentos` DISABLE KEYS */;
INSERT INTO `departamentos` VALUES ('1000','GERENCIA','CIUDAD REAL','31.840.269');
INSERT INTO `departamentos` VALUES ('1500','PRODUCCIÓN','CIUDAD REAL','16.211.383');
INSERT INTO `departamentos` VALUES ('2000','VENTAS','CIUDAD REAL','31.178.144');
INSERT INTO `departamentos` VALUES ('2100','VENTAS','BARCELONA','16.211.383');
INSERT INTO `departamentos` VALUES ('2200','VENTAS','VALENCIA','16.211.383');
INSERT INTO `departamentos` VALUES ('2300','VENTAS','MADRID','16.759.060');
INSERT INTO `departamentos` VALUES ('3000','INVESTIGACIÓN','CIUDAD REAL','16.759.060');
INSERT INTO `departamentos` VALUES ('3500','MERCADEO','CIUDAD REAL','22.222.222');
INSERT INTO `departamentos` VALUES ('4000','MANTENIMIENTO','CIUDAD REAL','333.333.333');
INSERT INTO `departamentos` VALUES ('4100','MANTENIMIENTO','BARCELONA','16.759.060');
INSERT INTO `departamentos` VALUES ('4200','MANTENIMIENTO','VALENCIA','16.759.060');
INSERT INTO `departamentos` VALUES ('4300','MANTENIMIENTO','MADRID','16.759.060');
/*!40000 ALTER TABLE `departamentos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `empleados`
--

DROP TABLE IF EXISTS `empleados`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `empleados` (
  `nDIEmp` varchar(12) COLLATE utf8_bin NOT NULL,
  `nomEmp` varchar(30) COLLATE utf8_bin NOT NULL,
  `sexEmp` char(1) COLLATE utf8_bin NOT NULL,
  `fecNac` date NOT NULL,
  `fecIncorporacion` date NOT NULL,
  `salEmp` float NOT NULL,
  `comisionE` float NOT NULL,
  `cargoE` varchar(15) COLLATE utf8_bin NOT NULL,
  `jefeID` varchar(12) COLLATE utf8_bin DEFAULT NULL,
  `codDepto` varchar(4) COLLATE utf8_bin NOT NULL,
  PRIMARY KEY (`nDIEmp`),
  KEY `FK_Empl` (`jefeID`),
  KEY `FK_Dpto` (`codDepto`),
  CONSTRAINT `FK_Dpto` FOREIGN KEY (`codDepto`) REFERENCES `departamentos` (`codDepto`),
  CONSTRAINT `FK_Empl` FOREIGN KEY (`jefeID`) REFERENCES `empleados` (`nDIEmp`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `empleados`
--

LOCK TABLES `empleados` WRITE;
/*!40000 ALTER TABLE `empleados` DISABLE KEYS */;
INSERT INTO `empleados` VALUES ('1.130.222','José Giraldo','M','1985-01-20','2000-11-01',1200000,400000,'Asesor','22.222.222','3500');
INSERT INTO `empleados` VALUES ('1.130.333','Pedro Blanco','M','1987-10-28','2000-10-01',800000,3000000,'Vendedor','31.178.144','2000');
INSERT INTO `empleados` VALUES ('1.130.444','Jesús Alfonso','M','1988-03-14','2000-10-01',800000,3500000,'Vendedor','31.178.144','2000');
INSERT INTO `empleados` VALUES ('1.130.555','Julián Mora','M','1989-07-03','2000-10-01',800000,3100000,'Vendedor','31.178.144','2200');
INSERT INTO `empleados` VALUES ('1.130.666','Manuel Millán','M','1990-12-08','2004-06-01',800000,3700000,'Vendedor','31.178.144','2300');
INSERT INTO `empleados` VALUES ('1.130.777','Marcos Cortez','M','1986-06-23','2000-04-16',2550000,500000,'Mecánico','333.333.333','4000');
INSERT INTO `empleados` VALUES ('1.130.782','Antonio Gil','M','1980-01-23','2010-04-16',850000,1500000,'Técnico','16.211.383','1500');
INSERT INTO `empleados` VALUES ('1.751.219','Melissa Roa','F','1960-06-19','2001-03-16',2250000,2500000,'Vendedor','31.178.144','2100');
INSERT INTO `empleados` VALUES ('11.111.111','Irene Díaz','F','1979-09-28','2004-06-01',1050000,200000,'Mecánico','333.333.333','4200');
INSERT INTO `empleados` VALUES ('16.211.383','Luis Pérez','M','1956-02-25','2000-01-01',5050000,0,'Director','31.840.269','1500');
INSERT INTO `empleados` VALUES ('16.759.060','Darío Casas','M','1960-04-05','1992-11-01',4500000,500000,'Investigador','31.840.269','3000');
INSERT INTO `empleados` VALUES ('19.709.802','William Daza','M','1982-10-09','1999-12-16',2250000,1000000,'Investigador','16.759.060','3000');
INSERT INTO `empleados` VALUES ('22.222.222','Carla López','F','1975-05-11','2005-07-16',4500000,500000,'Jefe Mercadeo','31.840.269','3500');
INSERT INTO `empleados` VALUES ('22.222.333','Carlos Rozo','M','1975-05-11','2001-09-16',750000,500000,'Vigilante','31.840.269','3500');
INSERT INTO `empleados` VALUES ('31.174.099','Diana Solarte','F','1957-11-19','1990-05-16',1250000,500000,'Secretaria','31.840.269','1000');
INSERT INTO `empleados` VALUES ('31.178.144','Rosa Angulo','F','1957-03-15','1998-08-16',3250000,3500000,'Jefe Ventas','31.840.269','2000');
INSERT INTO `empleados` VALUES ('31.840.269','María Rojas','F','1959-01-15','1990-05-16',6250000,1500000,'Gerente',NULL,'1000');
INSERT INTO `empleados` VALUES ('333.333.333','Elisa Rojas','F','1979-09-28','2004-06-01',3000000,1000000,'Jefe Mecánicos','31.840.269','4000');
INSERT INTO `empleados` VALUES ('333.333.334','Marisol Pulido','F','1979-10-01','1990-05-16',3250000,1000000,'Investigador','16.759.060','3000');
INSERT INTO `empleados` VALUES ('333.333.335','Ana Moreno','F','1992-01-05','2004-06-01',1200000,400000,'Secretaria','16.759.060','3000');
INSERT INTO `empleados` VALUES ('333.333.336','Carolina Ríos','F','1992-02-15','2000-10-01',1250000,500000,'Secretaria','16.211.383','1500');
INSERT INTO `empleados` VALUES ('333.333.337','Edith Muñoz','F','1992-03-31','2000-10-01',800000,3600000,'Vendedor','31.178.144','2100');
INSERT INTO `empleados` VALUES ('444.444','Abel Gómez','M','1939-12-24','2000-10-01',1050000,200000,'Mecánico','333.333.333','4300');
INSERT INTO `empleados` VALUES ('737.689','Mario Llano','M','1945-08-30','1990-05-16',2250000,2500000,'Vendedor','31.178.144','2300');
INSERT INTO `empleados` VALUES ('768.782','Joaquín Rosas','M','1947-07-07','1990-05-16',2250000,2500000,'Vendedor','31.178.144','2200');
INSERT INTO `empleados` VALUES ('888.888','Iván Duarte','M','1955-08-12','1998-05-16',1050000,200000,'Mecánico','333.333.333','4100');
/*!40000 ALTER TABLE `empleados` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2017-06-19 16:00:50