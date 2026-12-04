-- Who Does Bluebikes Actually Serve?
-- Stored procedures (MySQL 8). Run after clean_views.sql.

USE bluebikes;

DROP PROCEDURE IF EXISTS sp_safety_gaps;

DELIMITER //

-- sp_safety_gaps: station-level companion to Query 3 (crash risk by neighborhood).
-- Question: Which high ridership Boston stations have no protected bike lane nearby but have had bike crashes within a set distance?
-- Owner: Rachel Chertok
--   p_min_lane_m    a station counts as having no protected lane nearby if its nearest one is farther than this (meters)
--   p_max_crash_m   count crashes since 2023 within this distance of the station (meters)
--   p_min_quartile  lowest Boston ridership quartile to include (4 = busiest quarter only, 1 = all Boston stations)
-- Notes: A crash counts for the station it is closest to. Protected lanes come from the 2022 bike network, and SUPM
--        paths (meaning uncertain) count as protected. Busy stations WITH a protected lane nearby have as many crashes,
--        so treat the list as places to look, not proof that missing lanes cause crashes.
-- Example: CALL sp_safety_gaps(100, 150, 4);   -- busiest quarter, no protected lane within 100m, crashes within 150m (36 stations)
--          CALL sp_safety_gaps(200, 100, 3);   -- stricter lane gap, closer crashes, top half of stations (45 stations)
CREATE PROCEDURE sp_safety_gaps(
    IN p_min_lane_m   INT,
    IN p_max_crash_m  INT,
    IN p_min_quartile INT
)
BEGIN
    IF p_min_lane_m < 0 OR p_max_crash_m < 0 OR p_min_quartile NOT BETWEEN 1 AND 4 THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Distances must be 0 or more and p_min_quartile must be 1 to 4';
    END IF;

    SELECT r.station_id,
           r.station_name,
           n.neighborhood_name,
           r.ridership_quartile,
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
      AND r.ridership_quartile >= p_min_quartile
      AND s.nearest_protected_lane_m > p_min_lane_m
      AND c.nearest_station_m <= p_max_crash_m
    GROUP BY r.station_id, r.station_name, n.neighborhood_name, r.ridership_quartile,
             r.trips_jul_sep_2026, r.avg_daily_trips, s.nearest_protected_lane_m
    ORDER BY crashes_since_2023 DESC, r.trips_jul_sep_2026 DESC;
END //

DELIMITER ;
