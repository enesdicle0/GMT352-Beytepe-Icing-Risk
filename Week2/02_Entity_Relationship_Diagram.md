# Entity-Relationship Diagram

The database consists of six entities that represent pedestrian paths, terrain conditions, weather observations, icing susceptibility, maintenance activities and hazard reports.

```mermaid
erDiagram
    PEDESTRIAN_PATH ||--o| TERRAIN_CHARACTERISTICS : has
    PEDESTRIAN_PATH ||--o{ RISK_ASSESSMENT : receives
    WEATHER_RECORD ||--o{ RISK_ASSESSMENT : supports
    PEDESTRIAN_PATH ||--o{ MAINTENANCE_RECORD : requires
    PEDESTRIAN_PATH ||--o{ HAZARD_REPORT : receives

    PEDESTRIAN_PATH {
        int path_id PK
        string path_name
        string surface_type
        float length_m
        int importance_level
        geometry geom
        string data_source
        boolean is_synthetic
    }

    TERRAIN_CHARACTERISTICS {
        int terrain_id PK
        int path_id FK,UK
        float elevation_m
        float slope_deg
        float aspect_deg
        float solar_exposure
        boolean is_synthetic
    }

    WEATHER_RECORD {
        int weather_id PK
        datetime observation_time
        float temperature_c
        float precipitation_mm
        float humidity_pct
        string data_source
        boolean is_synthetic
    }

    RISK_ASSESSMENT {
        int assessment_id PK
        int path_id FK
        int weather_id FK
        datetime assessment_time
        float risk_score
        string risk_level
        string maintenance_priority
        boolean is_synthetic
    }

    MAINTENANCE_RECORD {
        int maintenance_id PK
        int path_id FK
        datetime maintenance_time
        string action_type
        string status
        string notes
        boolean is_synthetic
    }

    HAZARD_REPORT {
        int report_id PK
        int path_id FK
        datetime report_time
        string hazard_type
        string description
        string report_status
        boolean is_synthetic
    }
```

## Entity Relationships

| Relationship | Cardinality |
|---|---|
| Pedestrian Path - Terrain Characteristics | One-to-zero-or-one |
| Pedestrian Path - Risk Assessment | One-to-many |
| Weather Record - Risk Assessment | One-to-many |
| Pedestrian Path - Maintenance Record | One-to-many |
| Pedestrian Path - Hazard Report | One-to-many |

## Design Notes

Each pedestrian path is identified by a primary key and stored with its spatial geometry. Foreign keys connect the other entities to the relevant pedestrian paths and weather records.

A path may have several risk assessments, maintenance activities and hazard reports over time. The terrain record is unique for each path.

The is_synthetic attribute separates artificial records from real observations. This prevents sample data from being confused with actual icing events.

PK: Primary Key

FK: Foreign Key

UK: Unique Key
