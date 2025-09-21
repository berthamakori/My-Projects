SELECT DISTINCT 
    Country_name,
    Time_period,
    CAST(Est_population_in_millions AS DECIMAL (6,2)) AS Est_population_in_millions_2dp
FROM
	united_nations.access_to_basic_services;