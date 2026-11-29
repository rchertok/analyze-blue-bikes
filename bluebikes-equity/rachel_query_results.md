# Rachel Chertok — Query Results

## Which neighborhoods have the most residents per Bluebikes station, and how does that compare to household income?

| neighborhood_name | population | households | stations | residents_per_station | households_per_station | mean_household_income | pct_below_poverty |
|---|---:|---:|---:|---:|---:|---:|---:|
| West Roxbury | 31557 | 13554 | 3 | 10519 | 4518 | 163474 | 8.39 |
| Hyde Park | 35895 | 13160 | 8 | 4487 | 1645 | 124772 | 7.78 |
| Dorchester | 126527 | 47855 | 40 | 3163 | 1196 | 108437 | 19.25 |
| North End | 9436 | 5775 | 3 | 3145 | 1925 | 150167 | 11.12 |
| Mattapan | 27932 | 9926 | 9 | 3104 | 1103 | 107658 | 15.23 |
| Roslindale | 30018 | 12201 | 11 | 2729 | 1109 | 147685 | 8.16 |
| South Boston | 36766 | 18066 | 14 | 2626 | 1290 | 205271 | 11.09 |
| Chinatown | 4647 | 2348 | 2 | 2324 | 1174 | 101522 | 22.31 |
| Jamaica Plain | 41581 | 18659 | 18 | 2310 | 1037 | 162212 | 12.36 |
| Brighton | 48045 | 22165 | 21 | 2288 | 1055 | 113584 | 18.28 |
| East Boston | 43345 | 17736 | 22 | 1970 | 806 | 120120 | 15.67 |
| Roxbury | 50658 | 20531 | 28 | 1809 | 733 | 80238 | 26.28 |
| Mission Hill | 15407 | 6163 | 9 | 1712 | 685 | 84270 | 35.87 |
| Fenway | 33093 | 11324 | 21 | 1576 | 539 | 85726 | 34.71 |
| South End | 31058 | 16566 | 20 | 1553 | 828 | 214132 | 19.23 |
| Beacon Hill | 8026 | 5056 | 6 | 1338 | 843 | 248908 | 7.79 |
| Back Bay | 16912 | 9708 | 14 | 1208 | 693 | 249598 | 12.62 |
| West End | 8249 | 4490 | 7 | 1178 | 641 | 186669 | 11.23 |
| Charlestown | 20032 | 9606 | 20 | 1002 | 480 | 207976 | 8.82 |
| Allston | 21650 | 8127 | 24 | 902 | 339 | 95402 | 23.64 |
| Longwood | 5317 | 283 | 7 | 760 | 40 | 97917 | 18.38 |
| Downtown | 13582 | 5660 | 29 | 468 | 195 | 216271 | 22.89 |
| South Boston Waterfront | 6680 | 4415 | 19 | 352 | 232 | 246618 | 4.03 |

## What share of trips start or end near an MBTA stop?

| area | sample_trips | pct_start_near_t | pct_end_near_t | pct_start_or_end_near_t | pct_both_near_t |
|---|---:|---:|---:|---:|---:|
| All trips | 99990 | 54.1 | 54.4 | 77.0 | 31.5 |
| Boston starts | 59595 | 62.4 | 58.4 | 81.6 | 39.1 |

## Which high ridership stations have no protected bike lane nearby but have had bike crashes within a set distance?

| station_id | station_name | neighborhood_name | trips_jul_sep_2026 | avg_daily_trips | nearest_protected_lane_m | crashes_since_2023 | avg_crash_distance_m |
|---|---|---|---:|---:|---:|---:|---:|
| D32000 | Cambridge St at Joy St | West End | 17363 | 188.73 | 126 | 12 | 59 |
| B32000 | Newbury St at Hereford St | Back Bay | 18781 | 204.14 | 191 | 6 | 112 |
| A32010 | South Station - 700 Atlantic Ave | Downtown | 14919 | 162.16 | 236 | 5 | 27 |
| B32011 | Kenmore Square - 600 Beacon St | Fenway | 11412 | 124.04 | 112 | 5 | 73 |
| D32047 | Clarendon St at Newbury St | Back Bay | 11390 | 123.80 | 315 | 5 | 77 |
| A32004 | Longwood Ave at Binney St | Longwood | 18777 | 204.10 | 111 | 4 | 71 |
| D32032 | Silber Way | Fenway | 9662 | 105.02 | 162 | 4 | 115 |
| C32004 | Massachusetts Ave at Columbus Ave | South End | 9651 | 104.90 | 126 | 4 | 68 |
| D32049 | Stuart St at Berkeley St | Back Bay | 9430 | 102.50 | 302 | 4 | 113 |
| D32027 | Boston Public Market - Surface Rd at Sudbury St | Downtown | 8550 | 92.93 | 400 | 4 | 69 |
| D32002 | Washington St at Waltham St | South End | 7782 | 84.59 | 393 | 4 | 70 |
| C32008 | Boylston St at Fairfield St | Back Bay | 25360 | 275.65 | 415 | 3 | 91 |
| D32030 | Washington St at Temple Pl | Downtown | 12272 | 133.39 | 157 | 3 | 58 |
| C32029 | W Broadway at D St | South Boston | 11264 | 122.43 | 553 | 3 | 88 |
| C32006 | Washington St at Rutland St | South End | 11140 | 121.09 | 397 | 3 | 102 |
| Z32997 | Parker St at Huntington Ave | Fenway | 10408 | 113.13 | 269 | 3 | 51 |
| C32000 | Tremont St at E Berkeley St | South End | 10341 | 112.40 | 211 | 3 | 95 |
| D32035 | Harvard Ave at Brainerd Rd | Allston | 10111 | 109.90 | 621 | 3 | 102 |
| D32004 | Arch St at Franklin St | Downtown | 9268 | 100.74 | 198 | 3 | 66 |
| D32005 | Copley Square - Dartmouth St at Boylston St | Back Bay | 15193 | 165.14 | 338 | 2 | 51 |
| A32042 | Surface Rd at Summer St | Downtown | 14077 | 153.01 | 247 | 2 | 112 |
| C32003 | Back Bay T Stop - Dartmouth St at Stuart St | Back Bay | 13191 | 143.38 | 122 | 2 | 50 |
| D32045 | Dartmouth St at Newbury St | Back Bay | 12719 | 138.25 | 319 | 2 | 88 |
| B32060 | 700 Commonwealth Ave. | Fenway | 11010 | 119.67 | 199 | 2 | 66 |
| D32015 | Chinatown Gate Plaza | Chinatown | 9866 | 107.24 | 138 | 2 | 83 |
| B32003 | HMS/HSPH - Avenue Louis Pasteur at Longwood Ave | Longwood | 9725 | 105.71 | 360 | 2 | 80 |
| B32036 | One Brigham Circle | Mission Hill | 8157 | 88.66 | 523 | 2 | 44 |
| B32062 | Forsyth St at Huntington Ave | Fenway | 22459 | 244.12 | 284 | 1 | 93 |
| D32013 | Boylston St at Berkeley St | Back Bay | 18955 | 206.03 | 231 | 1 | 69 |
| D32010 | Cross St at Hanover St | North End | 16124 | 175.26 | 339 | 1 | 90 |
| B32004 | Aquarium T Stop - 200 Atlantic Ave | Downtown | 12552 | 136.43 | 183 | 1 | 86 |
| A32053 | Valenti Way at Haverhill St | West End | 10890 | 118.37 | 159 | 1 | 86 |
| C32016 | W Broadway at Dorchester St | South Boston | 10489 | 114.01 | 298 | 1 | 36 |
| C32057 | Harrison Ave at Mullins Way | South End | 9376 | 101.91 | 195 | 1 | 29 |
| C32093 | Harrison Ave at E. Dedham St | South End | 8539 | 92.82 | 398 | 1 | 146 |
| C32002 | Boston Medical Center - E Concord St at Harrison Ave | South End | 7901 | 85.88 | 224 | 1 | 48 |

### Stored procedure example: `CALL sp_safety_gaps(200, 100, 3);`

No protected lane within 200m, crashes within 100m, top half of Boston stations by ridership. First 10 of 45 rows.

| station_id | station_name | neighborhood_name | ridership_quartile | trips_jul_sep_2026 | avg_daily_trips | nearest_protected_lane_m | crashes_since_2023 | avg_crash_distance_m |
|---|---|---|---:|---:|---:|---:|---:|---:|
| C32072 | Washington St at Northampton St | Roxbury | 3 | 7444 | 80.91 | 245 | 6 | 52 |
| A32010 | South Station - 700 Atlantic Ave | Downtown | 4 | 14919 | 162.16 | 236 | 5 | 27 |
| D32027 | Boston Public Market - Surface Rd at Sudbury St | Downtown | 4 | 8550 | 92.93 | 400 | 4 | 69 |
| C32022 | Newmarket Square T Stop - Massachusetts Ave at Newmarket Square | Roxbury | 3 | 6545 | 71.14 | 822 | 4 | 61 |
| A32062 | Western Ave at Everett St | Allston | 3 | 4884 | 53.09 | 253 | 4 | 30 |
| D32068 | Cross St at Stillman St | North End | 3 | 4627 | 50.29 | 337 | 4 | 64 |
| Z32997 | Parker St at Huntington Ave | Fenway | 4 | 10408 | 113.13 | 269 | 3 | 51 |
| D32002 | Washington St at Waltham St | South End | 4 | 7782 | 84.59 | 393 | 3 | 51 |
| D32058 | Brighton Ave at Linden St | Allston | 3 | 7720 | 83.91 | 394 | 3 | 43 |
| E32003 | Hyde Square - Barbara St at Centre St | Jamaica Plain | 3 | 7673 | 83.40 | 485 | 3 | 49 |

## In which Boston neighborhoods do Bluebikes riders face the most bike crashes per trip, and how does that relate to income and protected lane coverage?

| neighborhood_name | stations | trips_jul_sep_2026 | crashes_since_2023 | crashes_per_10k_trips | pct_stations_protected_lane | mean_household_income | pct_below_poverty |
|---|---:|---:|---:|---:|---:|---:|---:|
| Roslindale | 11 | 7364 | 28 | 38.02 | 27 | 147685 | 8.16 |
| Dorchester | 40 | 50692 | 138 | 27.22 | 8 | 108437 | 19.25 |
| Roxbury | 28 | 104470 | 143 | 13.69 | 36 | 80238 | 26.28 |
| Jamaica Plain | 18 | 64789 | 76 | 11.73 | 33 | 162212 | 12.36 |
| Brighton | 21 | 64047 | 68 | 10.62 | 0 | 113584 | 18.28 |
| East Boston | 22 | 39493 | 24 | 6.08 | 55 | 120120 | 15.67 |
| South Boston | 14 | 76596 | 45 | 5.87 | 43 | 205271 | 11.09 |
| Allston | 24 | 158133 | 84 | 5.31 | 42 | 95402 | 23.64 |
| South End | 20 | 132296 | 61 | 4.61 | 15 | 214132 | 19.23 |
| Charlestown | 20 | 84759 | 39 | 4.60 | 40 | 207976 | 8.82 |
| Longwood | 7 | 50046 | 20 | 4.00 | 43 | 97917 | 18.38 |
| Fenway | 21 | 283427 | 111 | 3.92 | 67 | 85726 | 34.71 |
| North End | 3 | 31171 | 11 | 3.53 | 33 | 150167 | 11.12 |
| Mission Hill | 9 | 53134 | 18 | 3.39 | 22 | 84270 | 35.87 |
| Downtown | 29 | 240663 | 79 | 3.28 | 48 | 216271 | 22.89 |
| West End | 7 | 84019 | 27 | 3.21 | 71 | 186669 | 11.23 |
| South Boston Waterfront | 19 | 126195 | 34 | 2.69 | 47 | 246618 | 4.03 |
| Back Bay | 14 | 196618 | 50 | 2.54 | 14 | 249598 | 12.62 |
| Beacon Hill | 6 | 108905 | 22 | 2.02 | 100 | 248908 | 7.79 |
| Chinatown | 2 | 16901 | 3 | 1.78 | 0 | 101522 | 22.31 |
