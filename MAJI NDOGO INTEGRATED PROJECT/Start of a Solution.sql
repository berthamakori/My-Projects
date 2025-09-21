-- Using a window function on the total people served column, converting it into a rank.
-- SELECT
--     type_of_water_source,
--     SUM(number_of_people_served) AS Total_Number_of_people_served_per_source,
--     RANK() OVER (ORDER BY SUM(number_of_people_served) DESC) AS rank_by_population
-- FROM water_source
-- GROUP BY type_of_water_source;

--  which shared taps or wells should be fixed first?
-- SELECT
-- 	source_id,
-- 	type_of_water_source,
-- 	number_of_people_served ,
-- 	RANK() OVER (PARTITION BY type_of_water_source  ORDER BY number_of_people_served desc) AS priority_rank
-- FROM md_water_services.water_source; 

-- Using Dense_rank()
-- SELECT
-- 	source_id,
-- 	type_of_water_source,
-- 	number_of_people_served ,
-- 	DENSE_RANK() OVER (ORDER BY number_of_people_served desc) AS priority_rank
-- FROM md_water_services.water_source; 

-- Using Row_number()
-- SELECT
-- 	source_id,
-- 	type_of_water_source,
-- 	number_of_people_served ,
-- 	ROW_NUMBER() OVER (PARTITION BY type_of_water_source  ORDER BY number_of_people_served desc) AS priority_rank
-- FROM md_water_services.water_source; 

-- Using NTILE()
-- SELECT
-- 	source_id,
-- 	type_of_water_source,
-- 	number_of_people_served ,
-- 	NTILE(2) OVER (PARTITION BY type_of_water_source  ORDER BY number_of_people_served desc) AS priority_rank
-- FROM water_source
-- ORDER BY
-- 	type_of_water_source; 



