# GIS-Based Pedestrian Icing Risk Mapping and Winter Maintenance Planning

## Project Information

- University: Hacettepe University
- Department: Geomatics Engineering
- Course: GMT 352 - Geographical Information Systems
- Instructor: Dr. Berk Anbaroğlu
- Student: Enes Dicle
- Study Area: Beytepe Campus, Ankara

## Project Overview

During winter, icy pedestrian paths can make walking difficult and unsafe on Beytepe Campus. Some paths may be more susceptible to icing due to terrain characteristics, limited sunlight and weather conditions.

The aim of this project is to develop a GIS-based system to identify pedestrian paths with potential icing risk and support winter maintenance planning. The system will help determine which paths should receive priority for salting and maintenance.

## Project Objectives

- Identify pedestrian paths susceptible to icing.
- Examine terrain and weather characteristics.
- Develop a spatial database for risk assessment.
- Determine priority areas for winter maintenance.
- Support safer pedestrian movement on campus.

## Sustainable Development Goals

The project is related to UN Sustainable Development Goal 11: Sustainable Cities and Communities, particularly Target 11.7, which focuses on safe, inclusive and accessible public spaces.

## Tools and Software

- QGIS
- PostgreSQL
- PostGIS
- Python
- GitHub

## Project Schedule

| Week | Date | Planned Tasks |
| --- | --- | --- |
| Week 1 | 8 December 2026 | Problem definition, SDG research, legal and ethical aspects, initial requirements |
| Week 2 | 15 December 2026 | System requirements and design diagrams |
| Week 3 | 22 December 2026 | Database implementation, real data integration and SQL queries |
| Final | 27 December 2026 | Final report |

## Project Status

The project is currently in the planning and requirements definition stage.

## Reference Article

Işık, F., Kanyılmaz, R., Çağlak, S., Eraslan, S.,
& Zeybek, H. İ. (2026).

Spatially explicit modeling of road icing susceptibility
using GIS and a multi-criteria decision approach:
A case study of Gümüşhane city (Türkiye).

- [Research Article](https://doi.org/10.26833/ijeg.1777524)
- [Full Text PDF](https://dergipark.org.tr/en/download/article-file/5211288)
- [Literature Review](Week1/03_Literature_Review.md)
- ## Week 2 - System Design

- [System Requirements - Part II](Week2/01_Requirements_Part2.md)
- [Entity-Relationship Diagram](Week2/02_Entity_Relationship_Diagram.md)
- [Use-case Diagram](Week2/03_Use_Case_Diagram.md)
- [Class Diagram](Week2/04_Class_Diagram.md)
- [Sequence Diagram](Week2/05_Sequence_Diagram.md)

During Week 2, the system requirements and database design were completed. Six main entities and four design diagrams were prepared.

**Week 2 Status:** Completed.
## Week 3 - Database Implementation and Results

- [Week 3 Documentation](Week3/README.md)
- [Database Creation](Week3/01_Create_Tables.sql)
- [Real Path Data Integration](Week3/02_Import_Real_Paths.sql)
- [Terrain Data](Week3/03_Import_Terrain.sql)
- [Weather Data](Week3/04_Import_Weather.sql)
- [Synthetic Data Generation](Week3/05_Generate_Synthetic_Data.sql)
- [Path Importance Analysis](Week3/06_Path_Importance.sql)
- [Icing Susceptibility Assessment](Week3/07_Icing_Risk_Assessment.sql)
- [SQL Queries](Week3/08_Analysis_Queries.sql)
- [Spatial Results - GeoPackage](Week3/Beytepe_Risk_Results.gpkg)

### Main Results

| Parameter | Result |
|---|---:|
| Real pedestrian paths | 308 |
| Total pedestrian path length | 20.157 km |
| Campus facilities | 215 |
| Hourly weather records | 744 |
| Synthetic database records | 1,200 |
| Model assessments | 10,472 |
| High maintenance priority paths | 168 |
| Medium maintenance priority paths | 140 |

### Final Maps

- [Pedestrian Icing Susceptibility Map](Week3/Icing_Susceptibility.pdf)
- [Winter Maintenance Priority Map](Week3/Winter_Maintenance_Priority.pdf)

The results represent modeled susceptibility and maintenance priorities rather than confirmed icing events.

**Week 3 Status:** Completed.

