SET SQL_SAFE_UPDATES = 0;
SELECT 
	*
FROM 
	well_pollution_copy
WHERE 
	description LIKE 'Clean %';
UPDATE
	md_water_services.well_pollution_copy
SET
	description = 'Bacteria: E. coli'
WHERE
	description = 'Clean Bacteria: E. coli';

UPDATE
	md_water_services.well_pollution_copy
SET
	description = 'Bacteria: Giardia Lamblia'
WHERE
	description = 'Clean Bacteria: Giardia Lamblia';

UPDATE 
	md_water_services.well_pollution_copy
SET
	results = 'Contaminated: Biological' 
WHERE
	biological > 0.01
AND
	results = 'Clean';
DROP TABLE
	md_water_services.well_pollution_copy;