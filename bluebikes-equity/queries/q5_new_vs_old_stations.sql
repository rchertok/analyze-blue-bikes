-- Query 5: Recently added versus established stations
-- Question: Do recently added stations see ridership comparable to older stations in similar neighborhoods?
-- Owner: Amy Tran
-- Notes: Compares avg_daily_trips within Boston neighborhoods and includes an overall Boston row; per-neighborhood station counts are small.

USE bluebikes;

SELECT n.neighborhood_name AS area,
       ROUND(new_stations.new_avg, 2) AS new_avg_daily_trips,
       ROUND(old_stations.established_avg, 2) AS established_avg_daily_trips,
       ROUND(new_stations.new_avg / old_stations.established_avg, 2) AS new_to_established_ratio
FROM (
    SELECT s.neighborhood_id, AVG(s.avg_daily_trips) AS new_avg
    FROM v_station_active s
    WHERE s.municipality = 'Boston'
      AND s.station_cohort = 'after_sep_2025'
    GROUP BY s.neighborhood_id
) AS new_stations
JOIN (
    SELECT s.neighborhood_id, AVG(s.avg_daily_trips) AS established_avg
    FROM v_station_active s
    WHERE s.municipality = 'Boston'
      AND s.station_cohort = 'before_jul_2025'
    GROUP BY s.neighborhood_id
) AS old_stations
  ON new_stations.neighborhood_id = old_stations.neighborhood_id
JOIN neighborhood n ON n.neighborhood_id = new_stations.neighborhood_id

UNION ALL

SELECT 'Overall Boston' AS area,
       ROUND((SELECT AVG(s.avg_daily_trips)
              FROM v_station_active s
              WHERE s.municipality = 'Boston'
                AND s.station_cohort = 'after_sep_2025'), 2) AS new_avg_daily_trips,
       ROUND((SELECT AVG(s.avg_daily_trips)
              FROM v_station_active s
              WHERE s.municipality = 'Boston'
                AND s.station_cohort = 'before_jul_2025'), 2) AS established_avg_daily_trips,
       ROUND((SELECT AVG(s.avg_daily_trips)
              FROM v_station_active s
              WHERE s.municipality = 'Boston'
                AND s.station_cohort = 'after_sep_2025') /
             (SELECT AVG(s.avg_daily_trips)
              FROM v_station_active s
              WHERE s.municipality = 'Boston'
                AND s.station_cohort = 'before_jul_2025'), 2) AS new_to_established_ratio;
