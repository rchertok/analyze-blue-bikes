-- Query 4: E-bike usage by neighborhood and trip length
-- Question: How does e-bike usage vary across neighborhoods and trip lengths?
-- Owner: Amy Tran
-- Notes: Boston start stations only; round trips and neighborhoods with fewer than 200 sample trips are excluded.

USE bluebikes;

SELECT n.neighborhood_name,
       COUNT(*) AS sample_trips,
       ROUND(100 * AVG(t.bike_type_id = 2), 1) AS pct_ebike_overall,
       ROUND(100 * SUM(t.distance_bucket = 'under 1km' AND t.bike_type_id = 2) / NULLIF(SUM(t.distance_bucket = 'under 1km'), 0), 1) AS pct_under_1km,
       ROUND(100 * SUM(t.distance_bucket = '1 to 2km' AND t.bike_type_id = 2) / NULLIF(SUM(t.distance_bucket = '1 to 2km'), 0), 1) AS pct_1_to_2km,
       ROUND(100 * SUM(t.distance_bucket = '2 to 3km' AND t.bike_type_id = 2) / NULLIF(SUM(t.distance_bucket = '2 to 3km'), 0), 1) AS pct_2_to_3km,
       ROUND(100 * SUM(t.distance_bucket = '3 to 5km' AND t.bike_type_id = 2) / NULLIF(SUM(t.distance_bucket = '3 to 5km'), 0), 1) AS pct_3_to_5km,
       ROUND(100 * SUM(t.distance_bucket = '5km+' AND t.bike_type_id = 2) / NULLIF(SUM(t.distance_bucket = '5km+'), 0), 1) AS pct_5km_plus
FROM v_trip_clean t
JOIN neighborhood n ON n.neighborhood_id = t.start_neighborhood_id
WHERE t.start_municipality = 'Boston'
  AND t.is_round_trip = 0
GROUP BY n.neighborhood_id, n.neighborhood_name
HAVING COUNT(*) >= 200
ORDER BY n.neighborhood_name;
