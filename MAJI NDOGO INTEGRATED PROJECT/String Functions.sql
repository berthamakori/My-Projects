Select Distinct
	Country_name,
	Length(Country_name) AS String_length,
    Position('(' IN Country_name) AS Pos_opening_bracket,
    LEFT( Country_name,  Position('(' IN Country_name)-1) AS New_country_name,
    Length(RTRIM(LEFT( Country_name,  Position('(' IN Country_name)-1))) AS New_country_name_length
From 
	united_nations.access_to_basic_services
Where
	Country_name Like '%(%)%';