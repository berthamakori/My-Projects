-- USE md_water_services;
-- SELECT CONCAT(day(time_of_record), " ", monthname(time_of_record), " ", year(time_of_record)) FROM visits;

-- SELECT 
-- name,
-- wat_bas_r - LAG(wat_bas_r) OVER (PARTITION BY (name) ORDER BY (year)) AS Annual_Rate_of_Change
-- FROM 
-- global_water_access
-- ORDER BY
-- name;

-- SELECT
--     assigned_employee_id, 
--     COUNT(*) as visits_count
-- FROM 
-- 	visits
-- GROUP BY
-- 	assigned_employee_id
-- ORDER BY
-- 	visits_count ASC
-- LIMIT 2;

-- SELECT
-- 	employee_name,
--     assigned_employee_id
-- FROM employee;

-- SELECT 
--     location_id,
--     time_in_queue,
--     AVG(time_in_queue) OVER (PARTITION BY location_id ORDER BY visit_count) AS total_avg_queue_time
-- FROM 
--     visits
-- WHERE 
-- visit_count > 1 -- Only shared taps were visited > 1
-- ORDER BY 
--     location_id, time_of_record;

-- SELECT
--     TRIM('33 Angélique Kidjo Avenue ')
-- FROM
-- 	employee;

SELECT
	town_name, 
    COUNT(*) as employee_count
FROM 
	employee
WHERE
    town_name = 'Harare' and province_name = 'Kilimani'
GROUP BY
	town_name 
ORDER BY
	employee_count DESC;

-- SELECT
--     *
-- FROM
-- 	employee;