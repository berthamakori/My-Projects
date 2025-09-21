SELECT
	Loc.Country_name,
    Eco.Time_Period,
    IFNULL(Eco.Pct_unemployment,19.59) AS Pct_unemployment_imputed
FROM
	united_nations.geographic_location AS Loc
LEFT JOIN 
	united_nations.economic_indicators AS Eco
	ON Eco.Country_name = Loc.Country_name
WHERE 
	Region LIKE '%Central and Southern Asia%';