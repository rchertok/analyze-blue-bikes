-- Query 3: Safety gaps
-- Question: Which high ridership stations have no protected bike lane nearby but have had bike crashes within a set distance?
-- Owner: Rachel Chertok
-- Notes: Boston stations in the top ridership quartile (by full-data trips, Jul to Sep 2026), no protected lane within 100m, and at least one bike crash since 2023 within 150m.
--        A crash counts for the station it is closest to. Protected lanes come from the 2022 bike network, so lanes built since then are missing,
--        and SUPM paths (31.8 km, meaning uncertain) are counted as protected. The same query with adjustable thresholds is the stored procedure in procedures.sql:
--        CALL sp_safety_gaps(100, 150, 4);

USE bluebikes;

SELECT r.station_id,
       r.station_name,
       n.neighborhood_name,
       r.trips_jul_sep_2026,
       r.avg_daily_trips,
       s.nearest_protected_lane_m,
       COUNT(c.crash_id) AS crashes_since_2023,
       ROUND(AVG(c.nearest_station_m)) AS avg_crash_distance_m
FROM v_station_ridership r
JOIN v_station_active s ON s.station_id = r.station_id
JOIN neighborhood n     ON n.neighborhood_id = r.neighborhood_id
JOIN v_recent_crash c   ON c.nearest_station_id = r.station_id
WHERE r.municipality = 'Boston'
  AND r.ridership_quartile = 4
  AND s.nearest_protected_lane_m > 100
  AND c.nearest_station_m <= 150
GROUP BY r.station_id, r.station_name, n.neighborhood_name,
         r.trips_jul_sep_2026, r.avg_daily_trips, s.nearest_protected_lane_m
ORDER BY crashes_since_2023 DESC, r.trips_jul_sep_2026 DESC;
