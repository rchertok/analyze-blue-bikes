# Who Does Bluebikes Actually Serve?

CS3200 group project: Rachel Chertok, Linh Le, Amy Tran, Marissa Shapiro

We connect Bluebikes stations and trips to Boston neighborhoods, MBTA stops, the city's bike lane network, and bike crash records to see whether the system's growth is reaching the neighborhoods that need it most.

## Setup

1. Clone the repo (or download it from the Drive folder).
2. Open a terminal in this folder and run:

```
mysql --local-infile=1 -u root -p < schema.sql
mysql --local-infile=1 -u root -p < load.sql
mysql -u root -p < clean_views.sql
mysql -u root -p < procedures.sql
```

The last thing load.sql prints is a row count for every table. If any of them say 0, something went wrong, so check the error above it. clean_views.sql does the same for the views (v_station_active 620, v_trip_clean 99,990, v_station_ridership 620, v_recent_crash 1,245).

**Write queries against the `v_` views, not the raw tables.** They already drop the depot, the Hingham station, and inactive stations, and add things like distance buckets, round-trip flags, and ridership quartiles. See the comments in clean_views.sql for what each column means.

**If load.sql fails with "Loading local data is disabled":** the MySQL server has file loading turned off (it's off by default). Run this once, then run load.sql again. It resets when MySQL restarts, so you may need it again later.

```
mysql -u root -p -e "SET GLOBAL local_infile = 1;"
```

**If you get "command not found: mysql" on a Mac:** the MySQL installer doesn't add it to your PATH. Use the full path `/usr/local/mysql/bin/mysql` in place of `mysql` above.

**If you use MySQL Workbench instead of the terminal:** edit your connection, go to Advanced, and put `OPT_LOCAL_INFILE=1` in the Others box. Then in load.sql, replace every `'data/` with the full path to this folder's data folder, like `'/Users/you/bluebikes-equity/data/`. Windows paths need forward slashes.

## Trips: sample vs full

`data/trip_sample_100k.csv` is a random 100k of the July to September 2026 trips and is what load.sql uses. It's plenty for our queries. The full 1.66M trips are in `trip_full.zip` in the Drive. Only switch if we need it, and if you do, unzip it into `data/` and change the file name in load.sql.

## Tables

| Table | What it is | Rows |
|---|---|---|
| neighborhood | Boston's 24 neighborhoods | 24 |
| neighborhood_demographics | ACS 2020-2024 population, income, car ownership, poverty, commute mode | 24 |
| station | Bluebikes stations, with neighborhood, distance to nearest protected lane, station age cohort, and avg daily trips | 636 |
| trip | Bluebikes trips (sample) | 100,000 |
| bike_type | classic or electric | 2 |
| rider_type | member or casual | 2 |
| bike_lane_segment | city bike network segments (2022 version) | 3,159 |
| facility_type | what each lane code means and whether it counts as protected | 16 |
| station_lane | lane segments within 100m of a station | 1,483 |
| mbta_stop | T, commuter rail, ferry, and bus stops within 1km of a station | 3,772 |
| station_mbta_access | MBTA stops within 400m of a station | 6,512 |
| crash | Vision Zero bike crashes, 2015 to Oct 2026 | 4,128 |

## Data notes

- Neighborhoods, bike lanes, and crashes only cover Boston, so filter to `municipality = 'Boston'` for anything about equity, lanes, or safety.
- Station `X32999` is a Bluebikes depot, not a real station. Leave it out of ridership numbers.
- About 3.5% of trips start and end at the same station, so `distance_m = 0`. Filter those out for trip length questions.
- For "near the T," use `has_rapid_transit = 1`. Bus stops are everywhere so they make every station look connected.
- Crash `nearest_station_id` uses today's stations, so stick to recent years (2023+) when matching crashes to stations.
- The bike lane file is the 2022 version, so newer lanes are missing.

## What's in this folder

| File | What it does |
|---|---|
| schema.sql | creates the bluebikes database and its 12 tables |
| load.sql | loads the CSVs in data/ and prints a row count per table |
| clean_views.sql | the cleaning, done as views so the raw tables stay untouched |
| validate_views.sql | checks on the views; every row should show result = expected |
| procedures.sql | stored procedure sp_safety_gaps (extra credit) |
| queries/ | the six queries, one per file, each with its question as a comment |
| Bluebikes_Queries_and_Output.pdf | every query with its SQL and output, plus the stored procedure |

Queries:

1. q1_residents_per_station.sql: which neighborhoods have the most residents per station, next to income
2. q2_mbta_connections.sql: what share of trips start or end near rapid transit
3. q3_safety_by_neighborhood.sql: bike crashes per 10,000 trips by neighborhood, next to protected lane coverage and income
4. q4_ebike_usage.sql: e-bike share by neighborhood and trip length
5. q5_new_vs_old_stations.sql: ridership at new stations compared with established ones
6. q6_membership_by_income.sql: member share of trips by neighborhood income

Run a query with `mysql -u root -p < queries/q1_residents_per_station.sql`. Call the procedure with `CALL sp_safety_gaps(100, 150, 4);` (no protected lane within 100 m, crashes within 150 m, busiest quarter of Boston stations).

## Data sources

- Bluebikes System Data (trips): bluebikes.com/system-data
- Analyze Boston: Blue Bike Stations, Existing Bike Network (2022), Vision Zero Crash Records, Neighborhood Boundaries Approximated by 2020 Census Tracts
- MBTA GTFS feed
- U.S. Census American Community Survey 2020-2024 5-year estimates (via the Census API)
- Analyze Boston: 2020 Census Tracts in Boston

## How we used AI

We used Claude (Anthropic's AI assistant) in two places: a Claude chat to build the dataset, and Claude Code to build and query the database.

**What Claude did**

- **Built the dataset (Claude chat).** From the raw files we downloaded, Claude cleaned the trip data, matched stations, bike lanes, MBTA stops and crashes to each other and to neighborhoods by location, rolled census tracts up to neighborhoods, and produced the CSVs in data/.
- **Wrote the database code (Claude Code).** schema.sql, load.sql, clean_views.sql and validate_views.sql. It also fixed the errors and warnings we hit loading the data into MySQL.
- **Wrote queries 1 to 3 and the stored procedure sp_safety_gaps**, following the style of the queries already in the repo.
- **Assembled Bluebikes_Queries_and_Output.pdf** and made the charts and maps used in the presentation.

**What we did**

- Chose the topic, the data sources and the research questions.
- Decided what to keep, what to filter out, and how to define things like "new station" and "near the T."
- Reviewed every query and its output, and checked the numbers before using them.
- Decided how to present the findings. When a result didn't support a claim, we changed the question rather than the conclusion. For example, busy stations with a protected bike lane nearby had as many crashes as those without one, so Query 3 compares crash rates by neighborhood instead of blaming missing lanes.
