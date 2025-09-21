/*1. Are there any specific provinces, or towns where some sources are more abundant?
2. We identified that tap_in_home_broken taps are easy wins. Are there any towns where this is a particular problem?*/

/*To answer question 1,
STEP 1: Join Location to Visits table*/
SELECT 
	location.location_id,
	location.province_name,
    location.town_name,
	visits.visit_count
FROM
	location
JOIN
	visits
ON
	location.location_id = visits.location_id;
/*Now, we can join the water_source table on the key shared between water_source and visits.*/
/*STEP 2: Join water_source to the results from step 1*/
SELECT 
	location.location_id,
	location.province_name,
    location.town_name,
	visits.visit_count,
    water_source.type_of_water_source,
    water_source.number_of_people_served
FROM
	location
JOIN
	visits
ON
	location.location_id = visits.location_id
JOIN
	water_source
ON
	visits.source_id = water_source.source_id
WHERE visits.visit_count = 1;
/*Now that we verified that the table is joined correctly, we remove the location_id and visit_count columns from the query.*/ 
SELECT 
	location.province_name,
    location.town_name,
    water_source.type_of_water_source,
    water_source.number_of_people_served
FROM
	location
JOIN
	visits
ON
	location.location_id = visits.location_id
JOIN
	water_source
ON
	visits.source_id = water_source.source_id
WHERE visits.visit_count = 1;

/*Add the location_type column from location and time_in_queue from visits to our results set*/
SELECT 
	location.province_name,
    location.town_name,
    location.location_type,
    water_source.type_of_water_source,
    water_source.number_of_people_served,
    visits.time_in_queue
    
FROM
	visits
JOIN
	location
ON
	location.location_id = visits.location_id
JOIN
	water_source
ON
	visits.source_id = water_source.source_id
WHERE visits.visit_count = 1;

/*This table assembles data from different tables into one to simplify analysis*/
SELECT
water_source.type_of_water_source,
location.town_name,
location.province_name,
location.location_type,
water_source.number_of_people_served,
visits.time_in_queue,
well_pollution.results
FROM
visits
LEFT JOIN
well_pollution
ON well_pollution.source_id = visits.source_id
INNER JOIN
location
ON location.location_id = visits.location_id
INNER JOIN
water_source
ON water_source.source_id = visits.source_id
WHERE
visits.visit_count = 1;

/* Now we want to analyse the data in the results set. We can either create a CTE, and then
query it, or in my case, I'll make it a VIEW so it is easier to share with you. 
I'll call it the combined_analysis_table.*/
CREATE VIEW Combined_analysis_table AS
SELECT
	water_source.type_of_water_source,
	location.town_name,
	location.province_name,
	location.location_type,
	water_source.number_of_people_served,
	visits.time_in_queue,
	well_pollution.results
FROM
	visits
LEFT JOIN
	well_pollution
ON well_pollution.source_id = visits.source_id
INNER JOIN
	location
ON location.location_id = visits.location_id
INNER JOIN
	water_source
ON water_source.source_id = visits.source_id
WHERE
	visits.visit_count = 1;

Select *
FROM combined_analysis_table;

/*Calculate the population of each province using a Common Table Expression (CTE)*/
WITH province_totals AS (
    SELECT
        province_name,
        SUM(number_of_people_served) AS total_ppl_serv
    FROM
        combined_analysis_table
    GROUP BY
        province_name
)

/* Select and aggregate data for each province and source type, calculating percentages
The main query selects the province names, and then like we did last time, we create a bunch of columns for each type of water source with CASE
statements, sum each of them together, and calculate percentages.*/
SELECT
    ct.province_name,
    -- Calculate the percentage of people served by rivers in each province
    ROUND((SUM(CASE WHEN type_of_water_source = 'river' THEN number_of_people_served ELSE 0 END) * 100.0 / pt.total_ppl_serv), 0) AS river,
    -- Calculate the percentage of people served by shared taps in each province
    ROUND((SUM(CASE WHEN type_of_water_source = 'shared_tap' THEN number_of_people_served ELSE 0 END) * 100.0 / pt.total_ppl_serv), 0) AS shared_tap,
    -- Calculate the percentage of people served by taps in homes in each province
    ROUND((SUM(CASE WHEN type_of_water_source = 'tap_in_home' THEN number_of_people_served ELSE 0 END) * 100.0 / pt.total_ppl_serv), 0) AS tap_in_home,
    -- Calculate the percentage of people served by broken taps in homes in each province
    ROUND((SUM(CASE WHEN type_of_water_source = 'tap_in_home_broken' THEN number_of_people_served ELSE 0 END) * 100.0 / pt.total_ppl_serv), 0) AS tap_in_home_broken,
    -- Calculate the percentage of people served by wells in each province
    ROUND((SUM(CASE WHEN type_of_water_source = 'well' THEN number_of_people_served ELSE 0 END) * 100.0 / pt.total_ppl_serv), 0) AS well
/*We join the province_totals table to our combined_analysis_table so that the correct value for each province's pt.total_ppl_serv value is
used*/
FROM
    combined_analysis_table AS ct
JOIN
    province_totals AS pt ON ct.province_name = pt.province_name
/*Finally we group by province_name to get the provincial percentages.*/
GROUP BY
    ct.province_name
ORDER BY
    ct.province_name;

/*province_totals is a CTE that calculates the sum of all the people surveyed grouped by province.*/
WITH province_totals AS (
    SELECT
        province_name,
        SUM(number_of_people_served) AS total_ppl_serv
    FROM
        combined_analysis_table
    GROUP BY 
        province_name
)
SELECT *  				 /*If we replace it with this query, we should get a table of province names and summed up populations for each province*/
FROM Province_totals;   
/*Let's aggregate the data per town now. You might think this is simple, but one little town makes this hard. 
Recall that there are two towns in Maji Ndogo called Harare. One is in Akatsi, and one is in Kilimani. Amina is another example. 
So when we just aggregate by town, SQL doesn't distinguish between the different Harare's, so it combines their results.
To get around that, we have to group by province first, then by town, so that the duplicate towns are distinct because they are in different towns.*/

WITH town_totals AS (/*This CTE calculates the population of each town
−− Since there are two Harare towns, we have to group by province_name and town_name*/
SELECT 
	province_name, 
	town_name, 
    SUM(number_of_people_served) AS total_ppl_serv
FROM combined_analysis_table
GROUP BY 
	province_name,
	town_name
)
/*In the main query we select the province_name and the town_name and then calculate the percentage of people using each source type, using the
CASE statements.
Then we join town_totals to combined_analysis_table, but this time the town_names are not unique, so we have to join town_totals, but we
check that both the province_name and town_name matches the values in combined_analysis_table.*/
SELECT
ct.province_name,
ct.town_name,
ROUND((SUM(CASE WHEN type_of_water_source = 'river'
THEN number_of_people_served ELSE 0 END) * 100.0 / tt.total_ppl_serv), 0) AS river,
ROUND((SUM(CASE WHEN type_of_water_source = 'shared_tap'
THEN number_of_people_served ELSE 0 END) * 100.0 / tt.total_ppl_serv), 0) AS shared_tap,
ROUND((SUM(CASE WHEN type_of_water_source = 'tap_in_home'
THEN number_of_people_served ELSE 0 END) * 100.0 / tt.total_ppl_serv), 0) AS tap_in_home,
ROUND((SUM(CASE WHEN type_of_water_source = 'tap_in_home_broken'
THEN number_of_people_served ELSE 0 END) * 100.0 / tt.total_ppl_serv), 0) AS tap_in_home_broken,
ROUND((SUM(CASE WHEN type_of_water_source = 'well'
THEN number_of_people_served ELSE 0 END) * 100.0 / tt.total_ppl_serv), 0) AS well
FROM
combined_analysis_table AS ct
JOIN -- Since the town names are not unique, we have to join on a composite key
	town_totals AS tt 
ON 
	ct.province_name = tt.province_name AND ct.town_name = tt.town_name
GROUP BY -- We group by province first, then by town.
ct.province_name,
ct.town_name
ORDER BY
ct.town_name;   
 -- Before we jump into the data, let's store it as a temporary table first, so it is quicker to access.
/*Temporary tables in SQL are a nice way to store the results of a complex query. We run the query once, and the results are stored as a table. 
The catch? If you close the database connection, it deletes the table, so you have to run it again each time you start working in MySQL. The benefit is
that we can use the table to do more calculations, without running the whole query each time.*/

CREATE TEMPORARY TABLE town_aggregated_water_access(
WITH town_totals AS (
SELECT 
	province_name, 
	town_name, 
    SUM(number_of_people_served) AS total_ppl_serv
FROM combined_analysis_table
GROUP BY 
	province_name,
	town_name
)
SELECT
ct.province_name,
ct.town_name,
ROUND((SUM(CASE WHEN type_of_water_source = 'river'
THEN number_of_people_served ELSE 0 END) * 100.0 / tt.total_ppl_serv), 0) AS river,
ROUND((SUM(CASE WHEN type_of_water_source = 'shared_tap'
THEN number_of_people_served ELSE 0 END) * 100.0 / tt.total_ppl_serv), 0) AS shared_tap,
ROUND((SUM(CASE WHEN type_of_water_source = 'tap_in_home'
THEN number_of_people_served ELSE 0 END) * 100.0 / tt.total_ppl_serv), 0) AS tap_in_home,
ROUND((SUM(CASE WHEN type_of_water_source = 'tap_in_home_broken'
THEN number_of_people_served ELSE 0 END) * 100.0 / tt.total_ppl_serv), 0) AS tap_in_home_broken,
ROUND((SUM(CASE WHEN type_of_water_source = 'well'
THEN number_of_people_served ELSE 0 END) * 100.0 / tt.total_ppl_serv), 0) AS well
FROM
combined_analysis_table AS ct
JOIN -- Since the town names are not unique, we have to join on a composite key
	town_totals AS tt 
ON 
	ct.province_name = tt.province_name AND ct.town_name = tt.town_name
GROUP BY -- We group by province first, then by town.
ct.province_name,
ct.town_name
ORDER BY
ct.town_name);
SELECT * FROM town_aggregated_water_access;
SELECT
province_name,
town_name,
ROUND(tap_in_home_broken / (tap_in_home_broken + tap_in_home) * 100,0) AS Pct_broken_taps
FROM
town_aggregated_water_access;

CREATE TABLE Project_progress (
Project_id SERIAL PRIMARY KEY,
/* Project_id −− Unique key for sources in case we visit the same
source more than once in the future.
*/
source_id VARCHAR(20) NOT NULL REFERENCES water_source(source_id) ON DELETE CASCADE ON UPDATE CASCADE,
/* source_id −− Each of the sources we want to improve should exist,
and should refer to the source table. This ensures data integrity.
*/
Address VARCHAR(50), -- Street address
Town VARCHAR(30),
Province VARCHAR(30),
Source_type VARCHAR(50),
Improvement VARCHAR(50), --  What the engineers should do at that place
Source_status VARCHAR(50) DEFAULT 'Backlog' CHECK (Source_status IN ('Backlog', 'In progress', 'Complete')),
/* Source_status −− We want to limit the type of information engineers can give us, so we
limit Source_status.
− By DEFAULT all projects are in the "Backlog" which is like a TODO list.
− CHECK() ensures only those three options will be accepted. This helps to maintain clean data.
*/
Date_of_completion DATE, --  Engineers will add this the day the source has been upgraded.
Comments TEXT  -- Engineers can leave comments. We use a TEXT type that has no limit on char length
);

/*Project_progress_query*/
/*It joins the location, visits, and well_pollution tables to the water_source table. Since well_pollution only has data for wells, we have
to join those records to the water_source table with a LEFT JOIN and we used visits to link the various id's together*/
SELECT
location.address,
location.town_name,
location.province_name,
water_source.source_id,
water_source.type_of_water_source,
well_pollution.results,
CASE
        WHEN well_pollution.results = 'Contaminated: Chemical' THEN 'Install RO filter'  /*Improvement Wells*/
        WHEN well_pollution.results = 'Contaminated: Biological' THEN 'Install UV and RO filter'
        WHEN water_source.type_of_water_source = 'river' THEN 'Drill Well' /*Improvement River*/
        WHEN water_source.type_of_water_source = 'shared_tap'AND time_in_queue >= 30 THEN CONCAT("Install ", FLOOR(time_in_queue/30), " taps nearby") /*Improvements Shared Tap*/
        WHEN water_source.type_of_water_source = 'tap_in_home_broken' THEN 'Diagnose Local Infrastructure' /*Improvements In-home tap Broken*/
        ELSE NULL
END AS Improvement
FROM
water_source
LEFT JOIN
well_pollution ON water_source.source_id = well_pollution.source_id
INNER JOIN
visits ON water_source.source_id = visits.source_id
INNER JOIN
location ON location.location_id = visits.location_id 
/*First things first, let's filter the data to only contain sources we want to improve by thinking through the logic first.
1. Only records with visit_count = 1 are allowed.
2. Any of the following rows can be included:
a. Where shared taps have queue times over 30 min.
b. Only wells that are contaminated are allowed -- So we exclude wells that are Clean
c. Include any river and tap_in_home_broken sources*/
WHERE
visits.visit_count = 1 -- This must always be true
AND ( -- AND one of the following (OR) options must be true as well.
	results != 'Clean'
OR type_of_water_source IN ('tap_in_home_broken','river')
OR (type_of_water_source = 'shared_tap' AND time_in_queue >= 30)
);
/*Use some control flow logic to create Install UV filter or Install RO filter values in the Improvement column where the results of the pollution tests were
 Contaminated: Biological and Contaminated: Chemical respectively. Think about the data you'll need, and which table to find it in. 
/*Create view to reference into the INSERT INTO when adding data to project_progress.*/
CREATE VIEW Compiled_table AS(
SELECT
location.address,
location.town_name,
location.province_name,
water_source.source_id,
water_source.type_of_water_source,
well_pollution.results,
CASE
        WHEN well_pollution.results = 'Contaminated: Chemical' THEN 'Install RO filter'  /*Improvement Wells*/
        WHEN well_pollution.results = 'Contaminated: Biological' THEN 'Install UV and RO filter'
        WHEN water_source.type_of_water_source = 'river' THEN 'Drill Well' /*Improvement River*/
        WHEN water_source.type_of_water_source = 'shared_tap'AND time_in_queue >= 30 THEN CONCAT("Install ", FLOOR(time_in_queue/30), " taps nearby") /*Improvements Shared Tap*/
        WHEN water_source.type_of_water_source = 'tap_in_home_broken' THEN 'Diagnose Local Infrastructure' /*Improvements In-home tap Broken*/
        ELSE NULL
END AS Improvement
FROM
water_source
LEFT JOIN
well_pollution ON water_source.source_id = well_pollution.source_id
INNER JOIN
visits ON water_source.source_id = visits.source_id
INNER JOIN
location ON location.location_id = visits.location_id 
/*First things first, let's filter the data to only contain sources we want to improve by thinking through the logic first.
1. Only records with visit_count = 1 are allowed.
2. Any of the following rows can be included:
a. Where shared taps have queue times over 30 min.
b. Only wells that are contaminated are allowed -- So we exclude wells that are Clean
c. Include any river and tap_in_home_broken sources*/
WHERE
visits.visit_count = 1 -- This must always be true
AND ( -- AND one of the following (OR) options must be true as well.
	results != 'Clean'
OR type_of_water_source IN ('tap_in_home_broken','river')
OR (type_of_water_source = 'shared_tap' AND time_in_queue >= 30)
));
/*Add the data to Project_progress*/
INSERT INTO project_progress
(source_id,Address,Town,Province,Source_type,Improvement)
SELECT
source_id,
address,
town_name,
province_name,
type_of_water_source,
Improvement
FROM
compiled_table;