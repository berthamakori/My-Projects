/*Create Basic Services Table*/
-- CREATE TABLE united_nations.Basic_Services(
-- 	Country_name varchar(37),
--     Time_period int,
--     Pct_managed_drinking_water_services Numeric(5,2),
--     Pct_managed_sanitation_services Numeric(5,2),
--     PRIMARY KEY (Country_name, Time_period),
--     FOREIGN KEY (Country_name) REFERENCES Geographical_Location(Country_name)
-- );

-- INSERT INTO Basic_Services (Country_name, Time_period, Pct_managed_drinking_water_services, Pct_managed_sanitation_services)
-- SELECT
-- 	Country_name, 
--     Time_period, 
--     Pct_managed_drinking_water_services, 
--     Pct_managed_sanitation_services
-- FROM 
-- 	united_nations.access_to_basic_services;

-- SELECT * FROM united_nations.basic_services;

/*Create Economic Indicators Table*/
-- CREATE TABLE united_nations.Economic_Indicators(
-- 	Country_name varchar(37),
-- 	Time_period int,
-- 	Est_gdp_in_billions Numeric(8,2),
--     Est_population_in_millions Numeric(11,6),
--     Pct_unemployment Numeric(5,2),
--     PRIMARY KEY (Country_name, Time_period),
--     FOREIGN KEY (Country_name) REFERENCES Geographical_Location(Country_name)
-- );

-- INSERT INTO Economic_Indicators (Country_name, Time_period, Est_gdp_in_billions, Est_population_in_millions, Pct_unemployment)
-- SELECT
-- 	Country_name, 
--     Time_period, 
--      Est_gdp_in_billions, 
--      Est_population_in_millions, 
--      Pct_unemployment
-- FROM 
-- 	united_nations.access_to_basic_services;

SELECT * FROM united_nations.economic_indicators;