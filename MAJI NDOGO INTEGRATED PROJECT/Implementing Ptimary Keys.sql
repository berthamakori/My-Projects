
/* Create Geographical Location Table*/
-- CREATE TABLE united_nations.Geographical_Location (
-- Country_name varchar(37) PRIMARY KEY,
-- Sub_region varchar(25),
-- Region varchar(35), 
-- Land_area decimal(10,2)
-- );

-- INSERT INTO united_nations.geographical_location (Country_name,Sub_region,Region,Land_area)
-- SELECT
-- 	Country_name,
--     Sub_region,
--     Region,
--     AVG(Land_area) AS Country_area
-- FROM
-- 	united_nations.access_to_basic_services
-- GROUP BY 
-- 	Country_name,
--     Sub_region,
--     Region;
    
SELECT * FROM united_nations.geographical_location;

    