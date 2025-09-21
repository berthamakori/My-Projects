-- SELECT *
-- FROM location;

-- SELECT town_name, COUNT(*) AS records_per_town
-- FROM location
-- GROUP BY town_name
-- ORDER BY records_per_town DESC;

-- SELECT province_name, COUNT(*) AS records_per_province
-- FROM location
-- GROUP BY province_name
-- ORDER BY records_per_province DESC;
 
-- SELECT province_name, town_name, COUNT(*) AS records_per_town
-- FROM location
-- GROUP BY province_name, town_name
-- ORDER BY province_name, records_per_town DESC;

-- SELECT location_type, COUNT(*) AS Number_of_records
-- FROM location
-- GROUP BY location_type
-- ORDER BY Number_of_records ASC;

-- SELECT 23740 / (15910 + 23740) * 100
-- Our entire country was properly canvassed, and our dataset represents the situation on the ground.
-- 60% of our water sources are in rural communities across Maji Ndogo. We need to keep this in mind when we make decisions.

