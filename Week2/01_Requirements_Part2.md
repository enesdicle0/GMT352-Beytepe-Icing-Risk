# System Requirements – Part II

## 1. System Scope

The system focuses on pedestrian icing susceptibility and winter maintenance planning at Hacettepe University Beytepe Campus. It combines pedestrian path data, terrain characteristics and weather records to identify locations that may require winter maintenance.

## 2. Data Requirements

The database will contain six main entities:

- Pedestrian_Path
- Terrain_Characteristics
- Weather_Record
- Risk_Assessment
- Maintenance_Record
- Hazard_Report

Each pedestrian path will have a unique identifier and spatial information. Terrain data will include elevation, slope, aspect and solar exposure.

Weather records will include temperature, precipitation and humidity. Risk assessments will connect pedestrian paths with weather records.

## 3. Business Rules

- BR01: Each pedestrian path must have a unique ID.
- BR02: Each path can have one terrain characteristics record.
- BR03: A path can have multiple risk assessments over time.
- BR04: Each risk assessment must be linked to one path and one weather record.
- BR05: Icing susceptibility must be classified into five levels: Very Low, Low, Moderate, High and Very High.
- BR06: Maintenance priority must consider both icing susceptibility and path importance.
- BR07: A path can have multiple maintenance records and hazard reports.
- BR08: Artificial records must be clearly distinguished from real data.
- BR09: Hazard reports must not contain unnecessary personal information.

## 4. User Requirements

| Stakeholder | Requirement |
|---|---|
| Students and visitors | View potentially risky pedestrian paths and report icing hazards. |
| Academic and administrative staff | Identify risky areas around frequently used campus buildings. |
| Maintenance staff | View maintenance priorities and record completed activities. |
| Campus administration | Review winter maintenance needs and previous activities. |
| GIS specialist | Manage spatial data, calculate susceptibility scores and update maps. |

## 5. Main Use Cases

- UC01: Import and update pedestrian path data.
- UC02: Calculate icing susceptibility.
- UC03: View the icing susceptibility map.
- UC04: Identify priority maintenance locations.
- UC05: Submit a hazard report.
- UC06: Record a maintenance activity.
- UC07: Query historical risk and maintenance records.

## 6. System Constraints

The system will use PostgreSQL/PostGIS, QGIS and Python.

The susceptibility model will use selected terrain and weather factors. Its weights will be based on the literature and documented assumptions.

The system is intended to support maintenance decisions rather than provide real-time ice detection or guarantee pedestrian safety.

At least 200 artificial records per database table will be prepared during Week 3. Real-life spatial datasets will also be integrated.

## 7. Design Diagrams

The following diagrams will support the system design:

- Entity-Relationship Diagram
- Use-case Diagram
- Class Diagram
- Sequence Diagram
