# Class Diagram

The class diagram represents the main objects, attributes, methods and relationships of the Beytepe pedestrian icing risk management system.

```mermaid
classDiagram
    direction TB

    class PedestrianPath {
        +int path_id
        +string path_name
        +string surface_type
        +float length_m
        +int importance_level
        +geometry geom
        +string data_source
        +boolean is_synthetic
        +calculateLength()
        +updateImportance()
    }

    class TerrainCharacteristics {
        +int terrain_id
        +int path_id
        +float elevation_m
        +float slope_deg
        +float aspect_deg
        +float solar_exposure
        +boolean is_synthetic
        +extractTerrainValues()
    }

    class WeatherRecord {
        +int weather_id
        +datetime observation_time
        +float temperature_c
        +float precipitation_mm
        +float humidity_pct
        +string data_source
        +boolean is_synthetic
        +validateWeatherData()
    }

    class RiskAssessment {
        +int assessment_id
        +int path_id
        +int weather_id
        +datetime assessment_time
        +float risk_score
        +string risk_level
        +string maintenance_priority
        +boolean is_synthetic
        +calculateRiskScore()
        +classifyRisk()
        +determinePriority()
    }

    class MaintenanceRecord {
        +int maintenance_id
        +int path_id
        +datetime maintenance_time
        +string action_type
        +string status
        +string notes
        +boolean is_synthetic
        +scheduleMaintenance()
        +updateStatus()
    }

    class HazardReport {
        +int report_id
        +int path_id
        +datetime report_time
        +string hazard_type
        +string description
        +string report_status
        +boolean is_synthetic
        +submitReport()
        +verifyReport()
    }

    PedestrianPath "1" -- "0..1" TerrainCharacteristics : has
    PedestrianPath "1" -- "0..*" RiskAssessment : receives
    WeatherRecord "1" -- "0..*" RiskAssessment : supports
    PedestrianPath "1" -- "0..*" MaintenanceRecord : requires
    PedestrianPath "1" -- "0..*" HazardReport : receives

    RiskAssessment ..> TerrainCharacteristics : uses
```

## Class Responsibilities

- PedestrianPath: Stores spatial and descriptive information about campus paths.
- TerrainCharacteristics: Provides terrain values for each path segment.
- WeatherRecord: Stores meteorological conditions.
- RiskAssessment: Calculates susceptibility scores and maintenance priorities.
- MaintenanceRecord: Manages planned and completed maintenance activities.
- HazardReport: Stores and manages reported pedestrian hazards.

The class structure follows the database design. Methods represent the planned system operations that will support spatial analysis and maintenance planning.
