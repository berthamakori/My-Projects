SELECT
	Sub_region,
    Country_name,
    Time_period,
    Est_population_in_millions,
    ROUND(AVG( Est_population_in_millions) OVER(
		PARTITION BY Sub_region
        ORDER BY Time_period) , 4) AS Running_avg_population 
FROM
	united_nations.access_to_basic_services
WHERE
	Est_population_in_millions IS NOT NULL;