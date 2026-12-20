# Week 3 - Database Implementation and Spatial Analysis

## Database Implementation

The spatial database was implemented using PostgreSQL 15 and PostGIS 3.6.1. Six main tables were created based on the ER diagram developed in Week 2.

Each table contains 200 synthetic records, resulting in a total of 1,200 artificial records for database testing.

## Real-life Data Integration

| Dataset | Records |
|---|---:|
| OpenStreetMap pedestrian paths | 308 |
| Derived terrain records | 308 |
| Hourly ERA5 weather records | 744 |
| Campus facilities | 215 |

The total pedestrian network length is 20.157 km.

## Susceptibility Assessment

A simplified weighted scoring model was developed using four criteria:

| Criterion | Weight |
|---|---:|
| Temperature | 35% |
| Potential solar exposure | 30% |
| Precipitation | 25% |
| Relative humidity | 10% |

The weights are project assumptions inspired by the literature. They were not calibrated using field observations.

A total of 34 cold and wet hours were identified in January 2026. Each of the 308 pedestrian paths was assessed for these conditions, producing 10,472 model assessments.

## Main Results

The highest mean susceptibility score occurred on 1 January 2026 at 09:00 local time.

- Mean susceptibility score: 3.213
- Maximum susceptibility score: 3.332
- High maintenance priority: 168 paths
- Medium maintenance priority: 140 paths
- Low maintenance priority: 0 paths

All paths were classified as Moderate susceptibility during the selected reference event.

Maintenance priority was calculated separately using susceptibility and proximity to campus facilities.

## SQL Queries

Six SQL queries were developed and executed to examine susceptibility classes, maintenance priorities, priority paths, weather conditions, synthetic maintenance activities and synthetic hazard reports.

## Reproduction

1. Create the PostgreSQL database and enable PostGIS.
2. Execute the table creation script.
3. Import the OSM pedestrian GeoJSON into public.osm_paths_raw using QGIS, with gid as the primary key and geom as the geometry column (EPSG:4326).
4. Execute SQL scripts 02 to 08 in numerical order.

## Data Sources and Licensing

- OpenStreetMap contributors: https://www.openstreetmap.org/copyright
- OSM-derived spatial database data: Open Database License (ODbL).
- Copernicus DEM GLO-30: https://doi.org/10.5270/ESA-c5d3d65
- Weather data by Open-Meteo: https://open-meteo.com/
- Weather data licence: https://creativecommons.org/licenses/by/4.0/

Terrain products were produced using Copernicus WorldDEM-30 © DLR e.V. 2010-2014 and © Airbus Defence and Space GmbH 2014-2018 provided under COPERNICUS by the European Union and ESA; all rights reserved.

Weather data were transformed into database records and used in the susceptibility model.

## Limitations

The results represent modeled susceptibility, not confirmed icing events. The model uses approximate terrain exposure and regional weather data. No field validation was performed.

Synthetic maintenance and hazard records do not represent actual university activities.

**Week 3 Status:** Completed.
