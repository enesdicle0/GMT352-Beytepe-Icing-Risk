# System Requirements - Part I

## Functional Requirements

### Data Input

- FR01: The system shall import pedestrian path
  data from OpenStreetMap.

- FR02: The system shall import elevation and
  meteorological data.

- FR03: The system shall allow hazard reports
  and maintenance records to be added.

### Data Storage

- FR04: The system shall store spatial and
  non-spatial data in a PostgreSQL/PostGIS database.

- FR05: Each pedestrian path segment shall have
  a unique identifier.

- FR06: The system shall maintain relationships
  between paths, terrain data, weather records,
  risk assessments and maintenance records.

### Data Processing

- FR07: The system shall calculate terrain
  characteristics, including elevation, slope
  and aspect.

- FR08: The system shall calculate an icing
  susceptibility score using weighted criteria.

- FR09: The system shall classify pedestrian
  paths into five susceptibility levels.

- FR10: The system shall determine maintenance
  priorities based on icing susceptibility
  and path importance.

### Data Output

- FR11: The system shall display susceptibility
  levels on a map.

- FR12: The system shall provide SQL queries
  to identify high-priority pedestrian paths.

- FR13: The system shall provide information
  about planned and completed maintenance.

## Non-Functional Requirements

- NFR01 - Usability:
  Maps and query results should be clear
  and easy to understand.

- NFR02 - Data Integrity:
  Database constraints should prevent invalid
  records and inconsistent relationships.

- NFR03 - Privacy:
  Personal information and individual movement
  records shall not be collected.

- NFR04 - Scalability:
  The system should support additional paths,
  weather records and future study areas.

- NFR05 - Maintainability:
  New data and scoring criteria should be
  added without redesigning the entire system.

- NFR06 - Transparency:
  Data sources, assumptions and limitations
  shall be documented.

- NFR07 - Data Quality:
  Synthetic records shall be clearly separated
  from real data and field observations.

## Future Development

Detailed requirements, use cases, entity
relationships and system design diagrams
will be developed during Week 2.
