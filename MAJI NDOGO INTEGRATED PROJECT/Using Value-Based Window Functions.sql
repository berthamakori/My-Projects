SELECT
	Country_name,
    Time_period,
    Pct_managed_drinking_water_services,
    LAG(Pct_managed_drinking_water_services ) OVER( 
    PARTITION BY Country_name
    ORDER BY Time_period ASC) AS  Prev_year_pct_managed_drinking_water_services,
    Pct_managed_drinking_water_services- LAG(Pct_managed_drinking_water_services ) OVER( 
    PARTITION BY Country_name 
     ORDER BY Time_period ASC) AS ARC_pct_managed_drinking_water_services
FROM
	united_nations.access_to_basic_services;