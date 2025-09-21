WITH Incorrect_records AS (
SELECT 
				auditor_report.location_id AS Audit_location,
				visits.record_id,
				auditor_report.true_water_source_score AS Auditor_score,
				water_quality.subjective_quality_score AS Surveyor_score,
				visits.visit_count,
				employee.employee_name
			FROM 
				auditor_report
			JOIN
				visits
			ON 
				auditor_report.location_id = visits.location_id
			JOIN
				water_quality
			ON
				visits.record_id = water_quality.record_id 
			JOIN
				employee
			ON
				visits.assigned_employee_id = employee.assigned_employee_id 
				
			WHERE
				auditor_report.true_water_source_score != water_quality.subjective_quality_score
			AND
				visits.visit_count =1),
                
Error_count AS (SELECT DISTINCT 
	employee_name,
    COUNT(*) AS number_of_mistakes
FROM Incorrect_records
GROUP BY employee_name
ORDER BY number_of_mistakes DESC
),


Avg_error_count_per_empl AS (SELECT
ROUND(AVG(number_of_mistakes),0)
FROM Error_count
),


Suspect_list AS (SELECT
		employee_name,
		number_of_mistakes
		FROM
		error_count
		WHERE
		number_of_mistakes > (SELECT
		ROUND(AVG(number_of_mistakes),0)
		FROM Error_count)
)

SELECT *
FROM Incorrect_records
WHERE employee_name in ('Bella Azibo', 'Zuriel Matembo','Malachi Mavuso','Lalitha Kaburi');