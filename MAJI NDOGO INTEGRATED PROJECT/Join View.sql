-- CREATE VIEW Region_Country_Join AS 
-- SELECT
-- 	A.Country_name,
--     A.Sub_region,
--     B.Region
-- FROM
-- 	access_to_basic_services AS A
-- INNER JOIN 
-- 	geographic_location AS B
-- ON
-- 	A.Sub_region = B.Sub_region;

SELECT *
FROM region_country_join;

