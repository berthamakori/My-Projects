SELECT
	Country_name,
	ROUND(Land_area/(SELECT
						SUM(Land_area)
					FROM
						geographic_location     -- This is a Dynamic Query
					 WHERE
						Sub_region = g.Sub_region)*100) AS Pct_regional_land
FROM
	geographic_location AS g


-- SELECT
-- 	SUM(Land_area)
-- FROM
-- 	geographic_location
--  WHERE
-- 	Sub_region = 'Middle Africa';