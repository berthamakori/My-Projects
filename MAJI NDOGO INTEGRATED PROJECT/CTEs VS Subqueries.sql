-- SELECT *
-- FROM(
-- SELECT
-- 	Region,
--     Country_name,
--     Pct_managed_drinking_water_services,
--     Pct_managed_sanitation_services,												-- This is a subquery
--     Est_gdp_in_billions,
--     Avg(Est_gdp_in_billions) OVER (PARTITION BY Region) AS AVG_gdp_for_region
-- FROM
-- 	access_to_basic_services
-- WHERE
-- 	Region = 'Sub-Saharan Africa'
--     AND Time_period = 2020
--     AND Pct_managed_drinking_water_services < 60
-- 	) AS Regional_comparison 
-- WHERE Est_gdp_in_billions <  AVG_gdp_for_region;

-- USING A CTE
WITH Regional_avg_gdp AS (
					SELECT
						Region,
						Country_name,
						Pct_managed_drinking_water_services,
						Pct_managed_sanitation_services,												
						Est_gdp_in_billions,
						Avg(Est_gdp_in_billions) OVER (PARTITION BY Region) AS AVG_gdp_for_region
					FROM
						access_to_basic_services
					WHERE
						Region = 'Sub-Saharan Africa'
						AND Time_period = 2020
						AND Pct_managed_drinking_water_services < 60
)
SELECT *
FROM 
	Regional_avg_gdp;