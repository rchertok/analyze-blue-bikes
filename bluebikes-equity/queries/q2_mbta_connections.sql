-- Query 2: MBTA connections
-- Question: What share of trips start or end near an MBTA stop?
-- Owner: Rachel Chertok
-- Notes: "Near" means a rapid transit stop (subway, Green Line, Silver Line, Mattapan trolley) within 400m of the station. Bus stops are left out because almost every station has one within 400m.
--        Round trips are kept since this is about ridership, not trip length. The Boston row only counts trips that start at a Boston station.

USE bluebikes;

SELECT 'All trips' AS area,
       COUNT(*) AS sample_trips,
       ROUND(100 * AVG(ss.near_t), 1) AS pct_start_near_t,
       ROUND(100 * AVG(es.near_t), 1) AS pct_end_near_t,
       ROUND(100 * AVG(ss.near_t OR es.near_t), 1) AS pct_start_or_end_near_t,
       ROUND(100 * AVG(ss.near_t AND es.near_t), 1) AS pct_both_near_t
FROM v_trip_clean t
JOIN (
    SELECT s.station_id,
           EXISTS (SELECT 1
                   FROM station_mbta_access a
                   JOIN mbta_stop m ON m.stop_id = a.stop_id
                   WHERE a.station_id = s.station_id
                     AND m.has_rapid_transit = 1) AS near_t
    FROM v_station_active s
) AS ss ON ss.station_id = t.start_station_id
JOIN (
    SELECT s.station_id,
           EXISTS (SELECT 1
                   FROM station_mbta_access a
                   JOIN mbta_stop m ON m.stop_id = a.stop_id
                   WHERE a.station_id = s.station_id
                     AND m.has_rapid_transit = 1) AS near_t
    FROM v_station_active s
) AS es ON es.station_id = t.end_station_id

UNION ALL

SELECT 'Boston starts' AS area,
       COUNT(*) AS sample_trips,
       ROUND(100 * AVG(ss.near_t), 1) AS pct_start_near_t,
       ROUND(100 * AVG(es.near_t), 1) AS pct_end_near_t,
       ROUND(100 * AVG(ss.near_t OR es.near_t), 1) AS pct_start_or_end_near_t,
       ROUND(100 * AVG(ss.near_t AND es.near_t), 1) AS pct_both_near_t
FROM v_trip_clean t
JOIN (
    SELECT s.station_id,
           EXISTS (SELECT 1
                   FROM station_mbta_access a
                   JOIN mbta_stop m ON m.stop_id = a.stop_id
                   WHERE a.station_id = s.station_id
                     AND m.has_rapid_transit = 1) AS near_t
    FROM v_station_active s
) AS ss ON ss.station_id = t.start_station_id
JOIN (
    SELECT s.station_id,
           EXISTS (SELECT 1
                   FROM station_mbta_access a
                   JOIN mbta_stop m ON m.stop_id = a.stop_id
                   WHERE a.station_id = s.station_id
                     AND m.has_rapid_transit = 1) AS near_t
    FROM v_station_active s
) AS es ON es.station_id = t.end_station_id
WHERE t.start_municipality = 'Boston';
