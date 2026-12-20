# Sequence Diagram

This diagram represents the process of assessing icing susceptibility and determining winter maintenance priorities on Beytepe Campus.

```mermaid
sequenceDiagram
    actor GIS as GIS Specialist
    participant Q as QGIS
    participant DB as PostGIS Database
    participant R as Risk Assessment Module
    actor M as Maintenance Team

    GIS->>Q: Start susceptibility assessment
    Q->>DB: Request pedestrian path and terrain data
    DB-->>Q: Return spatial and terrain data
    Q->>DB: Request selected weather records
    DB-->>Q: Return weather information

    Q->>R: Send assessment input data
    R->>R: Check data completeness

    alt Required data is available
        loop For each pedestrian path
            R->>R: Calculate weighted susceptibility score
            R->>R: Determine susceptibility class
            R->>R: Calculate maintenance priority
            R->>DB: Save risk assessment
        end

        R-->>Q: Return assessment results
        Q-->>GIS: Display susceptibility map

        M->>DB: Request priority maintenance paths
        DB-->>M: Return ranked pedestrian paths
        M->>DB: Record maintenance activity
        DB-->>M: Confirm record

    else Required data is missing
        R-->>Q: Return missing data warning
        Q-->>GIS: Request data correction
    end
```

## Scenario Description

1. The GIS specialist starts the susceptibility assessment.
2. The system retrieves pedestrian path, terrain and weather data.
3. The assessment module checks the completeness of the input data.
4. A weighted susceptibility score is calculated for each path.
5. Susceptibility classes and maintenance priorities are assigned.
6. Assessment results are stored in the spatial database.
7. The results are displayed as a map in QGIS.
8. The maintenance team reviews priority paths and records maintenance activities.

If required input data is missing, the affected assessment is not completed until the missing information is corrected.

## Expected Result

The system produces a spatial susceptibility map and a ranked list of pedestrian paths to support winter maintenance planning.
