

CREATE DATABASE IF NOT EXISTS guest8;

USE guest8;


DROP TABLE IF EXISTS `VIAJANTE`, `ZONA`, `PARAGEM`, `TEM_ACESSO`, `CONCELHO`, `POSSUI`, `LINHA`, `VEICULO`, `INCLUI`, `PARA`;
CREATE TABLE `VIAJANTE` (
`ID` varchar(12) NOT NULL,
`Nome` varchar(32) NOT NULL,
`PData_de_validade` date NOT NULL,
`PPreco` decimal(4,2) NOT NULL,
`PN_de_passe` varchar(32) NOT NULL,
PRIMARY KEY (`ID`)
);

CREATE TABLE `ZONA` (
`Nome_Z` varchar(3) NOT NULL ,
`Area` varchar(32) NOT NULL,
PRIMARY KEY (`Nome_Z`)
);

CREATE TABLE `PARAGEM` (
`Nome_P` varchar(32) NOT NULL ,
`Nome_Z` varchar(3) NOT NULL,
PRIMARY KEY (`Nome_P`),
FOREIGN KEY(`Nome_Z`) REFERENCES `ZONA`(`Nome_Z`) ON DELETE CASCADE
  );
  
  CREATE TABLE `TEM_ACESSO`(
`ID` varchar(12) NOT NULL,
`Nome_Z` varchar(3) NOT NULL,
PRIMARY KEY (`ID`,`Nome_Z`),
  FOREIGN KEY (`ID`) REFERENCES `VIAJANTE` (`ID`) ON UPDATE CASCADE,
  FOREIGN KEY (`Nome_Z`) REFERENCES `ZONA` (`Nome_Z`) ON UPDATE CASCADE
  );
  
  CREATE TABLE `CONCELHO`(
`Nome_Z` varchar(3) NOT NULL,
`Concelho` varchar(32) NOT NULL,
-- PRIMARY KEY (`Nome_Z`),
-- UNIQUE KEY(`Concelho`),
FOREIGN KEY (`Nome_Z`) REFERENCES `ZONA` (`Nome_Z`) ON UPDATE CASCADE
  );
  
 CREATE TABLE `LINHA`(
  `N_da_linha` varchar(1) NOT NULL,
  `Nome_L` varchar(255) NOT NULL,
  `Cor` varchar(32) NOT NULL,
  `Horario` varchar(32) NOT NULL,
  `Extensao_da_linha` decimal(10,1) NOT NULL,
  `N_de_estacoes` int(2) NOT NULL,
  PRIMARY KEY (`N_da_linha`)
);

CREATE TABLE `POSSUI` ( 
`Nome_Z` varchar(12) NOT NULL,
`N_da_linha` varchar(3) NOT NULL,
PRIMARY KEY (`Nome_Z`,`N_da_linha`),
FOREIGN KEY (`Nome_Z`) REFERENCES `ZONA` (`Nome_Z`) ON UPDATE CASCADE,
FOREIGN KEY (`N_da_linha`) REFERENCES `LINHA` (`N_da_linha`) ON UPDATE CASCADE
  
  );
  
  CREATE TABLE  `VEICULO`(
  `ID_V` int(3) NOT NULL,
  `N_da_linha` varchar(1) NOT NULL,
  `N_de_carruagens` int(1) NOT NULL,
  `capacidade` int(3) NOT NULL,
  PRIMARY KEY (`ID_V`),
  FOREIGN KEY (`N_da_linha`) REFERENCES `LINHA` (`N_da_linha`) ON UPDATE CASCADE
);


CREATE TABLE `INCLUI`(
 	`N_da_linha` varchar(1) NOT NULL,
     `Nome_P` varchar(32) NOT NULL,
     PRIMARY KEY (`N_da_linha`, `Nome_P`),
 	FOREIGN KEY (`N_da_linha`) REFERENCES `LINHA` (`N_da_linha`) ON UPDATE CASCADE,
	FOREIGN KEY (`Nome_P`) REFERENCES `PARAGEM` (`Nome_P`) ON UPDATE CASCADE
 );
 
CREATE TABLE `PARA`(
     `Nome_P` varchar(32) NOT NULL,
     `ID_V` int(3) NOT NULL,
    `Horario` time NOT NULL,
     PRIMARY KEY (`ID_V`, `Nome_P`),
     FOREIGN KEY (`ID_V`) REFERENCES `VEICULO` (`ID_V`) ON UPDATE CASCADE,
     FOREIGN KEY (`Nome_P`) REFERENCES `PARAGEM` (`Nome_P`) ON UPDATE CASCADE
 );