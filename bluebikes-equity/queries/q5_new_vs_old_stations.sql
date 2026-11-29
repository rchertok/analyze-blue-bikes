-- Query 5: Recently added versus established stations
-- Question: Do recently added stations see ridership comparable to older stations in similar neighborhoods?
-- Owner: Amy Tran
-- Notes: Compares avg_daily_trips within Boston neighborhoods and includes an overall Boston row; per-neighborhood station counts are small.

USE bluebikes;

WITH neighborhood_comparison AS (
    SELECT n.neighborhood_name,
           AVG(CASE WHEN s.station_cohort = 'after_sep_2025' THEN s.avg_daily_trips END) AS new_avg,
           AVG(CASE WHEN s.station_cohort = 'before_jul_2025' THEN s.avg_daily_trips END) AS established_avg
    FROM v_station_active s
    JOIN neighborhood n ON n.neighborhood_id = s.neighborhood_id
    WHERE s.municipality = 'Boston'
    GROUP BY n.neighborhood_id, n.neighborhood_name
    HAVING new_avg IS NOT NULL AND established_avg IS NOT NULL
)
SELECT neighborhood_name AS area,
       ROUND(new_avg, 2) AS new_avg_daily_trips,
       ROUND(established_avg, 2) AS established_avg_daily_trips,
       ROUND(new_avg / established_avg, 2) AS new_to_established_ratio
FROM neighborhood_comparison
UNION ALL
SELECT 'Overall Boston' AS area,
       ROUND(AVG(CASE WHEN station_cohort = 'after_sep_2025' THEN avg_daily_trips END), 2),
       ROUND(AVG(CASE WHEN station_cohort = 'before_jul_2025' THEN avg_daily_trips END), 2),
       ROUND(AVG(CASE WHEN station_cohort = 'after_sep_2025' THEN avg_daily_trips END) /
             AVG(CASE WHEN station_cohort = 'before_jul_2025' THEN avg_daily_trips END), 2)
FROM v_station_active
WHERE municipality = 'Boston'
ORDER BY area;
