# Mini-world

## System Description

The system represents the outdoor pedestrian
network of Hacettepe University's Beytepe Campus
during winter.

It combines spatial data, terrain characteristics,
weather records and maintenance information to
identify pedestrian paths with potential icing
susceptibility.

Each pedestrian path is divided into identifiable
segments. These segments are evaluated individually
to determine susceptibility levels and maintenance
priorities.

## System Boundaries

The system includes:

- Outdoor pedestrian paths within the campus.
- Terrain and environmental characteristics.
- Campus buildings and important facilities.
- Meteorological records.
- Icing susceptibility assessments.
- Hazard reports.
- Salting and winter maintenance activities.

The system does not include indoor areas,
vehicle traffic management or real-time
ice detection.

## Main Entities

| Entity | Description |
| --- | --- |
| Pedestrian_Path | Location, length and type of pedestrian path segments |
| Terrain_Characteristics | Elevation, slope, aspect and potential solar exposure |
| Weather_Record | Temperature, precipitation and observation time |
| Risk_Assessment | Susceptibility score, class and maintenance priority |
| Maintenance_Record | Planned and completed winter maintenance activities |
| Hazard_Report | Reported icing locations and observation details |

## Stakeholders and Actors

| Stakeholder | Role |
| --- | --- |
| Students | Use campus paths and report potential icing hazards |
| University Staff | Use pedestrian routes and report unsafe conditions |
| Visitors | Benefit from safer campus access |
| Maintenance Team | Review priority paths and record maintenance activities |
| University Administration | Evaluate campus safety and allocate maintenance resources |
| GIS Specialist | Manage spatial data and perform susceptibility analysis |

## Business Rules

- Each pedestrian path segment has a unique ID.
- Each path segment has associated terrain information.
- A path segment may have multiple risk assessments.
- Each risk assessment is associated with a weather record.
- A path segment may receive multiple maintenance activities.
- Multiple hazard reports may refer to the same path segment.
- Susceptibility is classified into five levels.
- Maintenance priority considers both icing susceptibility and the importance of the path.
- Synthetic records must be distinguishable from real observations.

## Expected System Workflow

1. Collect pedestrian path and environmental data.
2. Store the information in a spatial database.
3. Calculate icing susceptibility for path segments.
4. Identify paths requiring priority maintenance.
5. Record maintenance activities and hazard reports.
6. Display results through maps and database queries.

The system is designed as a decision support
tool for campus winter maintenance planning.
