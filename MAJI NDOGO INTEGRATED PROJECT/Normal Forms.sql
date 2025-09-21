-- DROP DATABASE IF EXISTS company_data;
-- First Normal Form(1NF)
-- CREATE DATABASE `company_data`;
-- USE company_data;

-- CREATE TABLE `Company_employees` (
--   `Employee_id` varchar(10) NOT NULL,
--   `Name` varchar(45) DEFAULT NULL,
--   `Job_code` varchar(45) NOT NULL,
--   `Job_title` varchar(45) DEFAULT NULL,
--   `State_code` int DEFAULT NULL,
--   `Home_state` varchar(45) DEFAULT NULL,
--   PRIMARY KEY (`Employee_id`,`Job_code`)
-- );

-- INSERT INTO `Company_employees` (`Employee_id`,`Name`,`Job_code`,`Job_title`,`State_code`,`Home_state`) VALUES ('E001','Carmel','J01','Chef',26,'Cape Town');
-- INSERT INTO `Company_employees` (`Employee_id`,`Name`,`Job_code`,`Job_title`,`State_code`,`Home_state`) VALUES ('E001','Carmel','J02','Waiter',26,'Cape Town');
-- INSERT INTO `Company_employees` (`Employee_id`,`Name`,`Job_code`,`Job_title`,`State_code`,`Home_state`) VALUES ('E002','Stefanie','J02','Waiter',56,'Joburg');
-- INSERT INTO `Company_employees` (`Employee_id`,`Name`,`Job_code`,`Job_title`,`State_code`,`Home_state`) VALUES ('E002','Stefanie','J03','Bartender',56,'Joburg');
-- INSERT INTO `Company_employees` (`Employee_id`,`Name`,`Job_code`,`Job_title`,`State_code`,`Home_state`) VALUES ('E003','Lisa','J01','Chef',5,'Nairobi');

-- Second Normal Form(2NF)
-- Select * From company_employees;
-- CREATE TABLE Employees (PRIMARY KEY('Employee_id')) AS
-- SELECT DISTINCT 
-- 	Employee_id,
--     Name,
--     State_code,
--     Home_state
-- FROM
-- 	company_data.company_employees;

-- Select * From employees;

-- CREATE TABLE Jobs (PRIMARY KEY('Job_code')) AS
-- SELECT DISTINCT 
-- 	Job_code,
--     Job_title
-- FROM
-- 	company_data.company_employees;
    
-- CREATE TABLE Employee_roles (PRIMARY KEY (Employee_id,Job_code )) AS
-- SELECT DISTINCT 
-- 	Employee_id,
-- 	Job_code
--    
-- FROM
-- 	company_data.company_employees;

-- Third Normal Form(3NF)
-- CREATE TABLE States (PRIMARY KEY (State_code)) AS
-- SELECT DISTINCT
-- 	State_code,
-- 	Home_state
-- FROM
-- 	company_data.company_employees;

-- ALTER TABLE employees
-- DROP COLUMN Home_state;

Select *
from company_data.states;