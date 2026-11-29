-- Query 3b: Bike crash risk per trip by neighborhood
-- Question: In which Boston neighborhoods do Bluebikes riders face the most bike crashes per trip, and how does that relate to income and protected lane coverage?
-- Owner: Rachel Chertok
-- Notes: Crashes are bike crashes since 2023 within 400m of a station, counted in the neighborhood of their closest station. Trips are full-data Jul to Sep 2026 starts + ends.
--        The rate is a relative index (about 3.8 years of crashes over one summer of trips), so compare neighborhoods to each other, not to a real-world rate.
--        Crash records include all cyclists, not just Bluebikes riders. Where more people ride their own bikes, Bluebikes trips undercount exposure and the rate runs high.
--        Neighborhoods with fewer than 5,000 trips are excluded (Hyde Park, Mattapan, West Roxbury: 0 to 2 crashes each, too few for a stable rate). Harbor Islands has no stations.
--        Protected lane coverage is the share of the neighborhood's stations with a protected lane within 100m (2022 lane data).

USE bluebikes;

SELECT n.neighborhood_name,
       st.stations,
       st.trips_jul_sep_2026,
       COALESCE(cr.crashes, 0) AS crashes_since_2023,
       ROUND(10000 * COALESCE(cr.crashes, 0) / st.trips_jul_sep_2026, 2) AS crashes_per_10k_trips,
       st.pct_stations_protected_lane,
       d.mean_household_income,
       d.pct_below_poverty
FROM neighborhood n
JOIN neighborhood_demographics d ON d.neighborhood_id = n.neighborhood_id
JOIN (
    SELECT s.neighborhood_id,
           COUNT(*) AS stations,
           SUM(s.trips_jul_sep_2026) AS trips_jul_sep_2026,
           ROUND(100 * AVG(s.nearest_protected_lane_m <= 100)) AS pct_stations_protected_lane
    FROM v_station_active s
    WHERE s.municipality = 'Boston'
    GROUP BY s.neighborhood_id
) AS st ON st.neighborhood_id = n.neighborhood_id
LEFT JOIN (
    SELECT s.neighborhood_id, COUNT(*) AS crashes
    FROM v_recent_crash c
    JOIN v_station_active s ON s.station_id = c.nearest_station_id
    WHERE s.municipality = 'Boston'
      AND c.nearest_station_m <= 400
    GROUP BY s.neighborhood_id
) AS cr ON cr.neighborhood_id = n.neighborhood_id
WHERE st.trips_jul_sep_2026 >= 5000
ORDER BY crashes_per_10k_trips DESC;
