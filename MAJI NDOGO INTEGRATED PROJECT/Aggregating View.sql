-- CREATE VIEW Region_Aggregation AS
-- SELECT 
-- 	Region,
--     SUM(Est_population_in_millions) AS Total_population_in_millions,
--     AVG(Est_gdp_in_billions) AS AVG_GDP_in_billions
-- FROM
-- 	access_to_basic_services
-- GROUP BY
-- 	Region;

SELECT *
FROM region_aggregation;