-- SELECT *
-- FROM geographic_location;

SELECT
	geoloc.Country_name,
    geoloc.Land_area,
    geoloc.Sub_region,
	ROUND(geoloc.Land_area / land_per_region.Total_land_area,1) * 100 AS Pct_of_region_land
FROM
	geographic_location AS geoloc
JOIN
		(SELECT
			Sub_region,
			SUM(Land_area) AS Total_land_area
		FROM
			geographic_location
		GROUP BY
			Sub_region) AS Land_per_region
ON
	geoloc.Sub_region = Land_per_region.Sub_region;
