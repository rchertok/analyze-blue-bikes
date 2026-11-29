-- Query 6: Membership by neighborhood income
-- Question: Do trips starting in lower-income Boston neighborhoods have a lower share of Bluebikes members vs. casual riders?
-- Owner: Amy Tran
-- Notes: Income is mean household income. Fenway, Allston, Mission Hill, and Longwood may look lower-income because their populations include dorm residents.

USE bluebikes;

WITH neighborhood_membership AS (
    SELECT n.neighborhood_name,
           COUNT(*) AS sample_trips,
           ROUND(100 * AVG(t.rider_type_id = 1), 1) AS pct_member,
           d.mean_household_income,
           d.pct_below_poverty
    FROM v_trip_clean t
    JOIN neighborhood n ON n.neighborhood_id = t.start_neighborhood_id
    JOIN neighborhood_demographics d ON d.neighborhood_id = n.neighborhood_id
    WHERE t.start_municipality = 'Boston'
      AND n.neighborhood_name <> 'Harbor Islands'
    GROUP BY n.neighborhood_id, n.neighborhood_name, d.mean_household_income, d.pct_below_poverty
    HAVING COUNT(*) >= 200
)
SELECT neighborhood_name,
       sample_trips,
       pct_member,
       mean_household_income,
       RANK() OVER (ORDER BY mean_household_income) AS income_rank,
       pct_below_poverty
FROM neighborhood_membership
ORDER BY mean_household_income;
