-- Query 1: Residents per station vs. income
-- Question: Which neighborhoods have the most residents per Bluebikes station, and how does that compare to household income?
-- Owner: Rachel Chertok
-- Notes: Income is mean household income (the census median can't be combined across tracts). Harbor Islands is excluded (29 residents, 0 households).
--        Population includes dorm residents, so households_per_station is included as a second measure; Longwood, Fenway, Allston, and Mission Hill look more crowded by population than by households.

USE bluebikes;

SELECT n.neighborhood_name,
       d.population,
       d.households,
       COALESCE(st.stations, 0) AS stations,
       ROUND(d.population / NULLIF(st.stations, 0)) AS residents_per_station,
       ROUND(d.households / NULLIF(st.stations, 0)) AS households_per_station,
       d.mean_household_income,
       d.pct_below_poverty
FROM neighborhood n
JOIN neighborhood_demographics d ON d.neighborhood_id = n.neighborhood_id
LEFT JOIN (
    SELECT s.neighborhood_id, COUNT(*) AS stations
    FROM v_station_active s
    WHERE s.municipality = 'Boston'
    GROUP BY s.neighborhood_id
) AS st ON st.neighborhood_id = n.neighborhood_id
WHERE n.neighborhood_name <> 'Harbor Islands'
ORDER BY residents_per_station DESC;
