CREATE SCHEMA `food_inspections_schema` ;

#TRUNCATE TABLE food_inspections_schema.inspections_table;
CREATE TABLE `food_inspections_schema`.`inspections_table` (
`Inspection ID` VARCHAR(50) NOT NULL,
`DBA Name` TEXT NULL,
`AKA Name` TEXT NULL,
`License #` INT NULL,
`Facility Type` TEXT NULL,
`Risk` TEXT NULL,
`Address` TEXT NULL,
`City` TEXT NULL,
`State` TEXT NULL,
`Zip` INT NULL,
`Inspection Date` TEXT NULL,
`Inspection Type` TEXT NULL,
`Results` TEXT NULL,
`Violations` TEXT NULL,
`Latitude` DOUBLE NULL,
`Longitude` DOUBLE NULL,
`Location` TEXT NULL,
PRIMARY KEY(`Inspection ID`)
);

#SET GLOBAL local_infile=1; #Allows files to be read from system, server side
LOAD DATA LOCAL INFILE "C:/Users/wesle/OneDrive/Documentos/Data Science/Food Inspections/Food_Inspections_20270101.csv"
INTO TABLE inspections_table
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES;

