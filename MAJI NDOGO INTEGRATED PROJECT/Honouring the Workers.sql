SELECT
	town_name, 
    COUNT(*) as employee_count
FROM 
	employee
GROUP BY
	town_name
ORDER BY
	employee_count DESC;