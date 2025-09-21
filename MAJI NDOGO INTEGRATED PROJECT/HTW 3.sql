-- SELECT *
-- FROM water_source;

-- How many people did we survey in total?
SELECT SUM(number_of_people_served) AS Population_served
FROM water_source
ORDER BY Population_served;

-- How many wells, taps and rivers are there?
-- SELECT type_of_water_source, COUNT(*) AS Number_of_sources
-- FROM water_source
-- GROUP BY type_of_water_source
-- ORDER BY Number_of_sources DESC;

-- How many people share particular types of water sources on average?
-- SELECT type_of_water_source, AVG(number_of_people_served) AS AVG_Number_of_people_served_per_source
-- FROM water_source
-- GROUP BY type_of_water_source
-- ORDER BY ROUND('AVG_Number_of_people_served_per_source', 1);

-- A few important things that apply to tap_in_home and broken_tap_in_home.
-- The surveyors combined the data of many households together and added this as a single tap record, but each household actually has its own tap. 
-- In addition to this, there is an average of 6 people living in a home. So 6 people actually share 1 tap (not 644)
-- This means that 1 tap_in_home actually represents 644 ÷ 6 = ± 100 taps.

-- How many people are getting water from each type of source?
-- SELECT type_of_water_source, SUM(number_of_people_served) AS Total_Number_of_people_served_per_source
-- FROM water_source
-- GROUP BY type_of_water_source
-- ORDER BY Total_Number_of_people_served_per_source DESC;

-- We need the total number of citizens then use the result of that and divide each of the SUM(number_of_people_served) by that number, times 100, to get percentages.
-- SELECT SUM(number_of_people_served)  AS Total_citizens
-- FROM water_source;
-- SELECT
-- type_of_water_source, 
-- ROUND((SUM(number_of_people_served) /27628140 * 100))AS Percentage_of_people_served_per_source
-- FROM water_source
-- GROUP BY type_of_water_source
-- ORDER BY Percentage_of_people_served_per_source DESC;

-- 43% of our people are using shared taps in their communities, and on average, we saw earlier, that 2000 people share one shared_tap.
-- By adding tap_in_home and tap_in_home_broken together, we see that 31% of people have water infrastructure installed in their homes, but 45%
-- (14/31) of these taps are not working! This isn't the tap itself that is broken, but rather the infrastructure like treatment plants, reservoirs, pipes, and
-- pumps that serve these homes that are broken.
-- 18% of people are using wells. But only 4916 out of 17383 are clean = 28% (from last week).