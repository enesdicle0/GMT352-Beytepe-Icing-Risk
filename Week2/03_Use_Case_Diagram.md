# Use-case Diagram

The diagram shows how different campus users and technical staff interact with the proposed icing susceptibility and winter maintenance system.

```mermaid
flowchart LR
    U["Campus Users"]
    M["Maintenance Team"]
    A["University Administration"]
    G["GIS Specialist"]

    subgraph SYS["Beytepe Icing Risk Management System"]
        direction TB
        UC1([Import and update spatial data])
        UC2([Calculate icing susceptibility])
        UC3([View susceptibility map])
        UC4([Identify priority maintenance paths])
        UC5([Submit hazard report])
        UC6([Record maintenance activity])
        UC7([Query historical records])
    end

    U --- UC3
    U --- UC5

    M --- UC3
    M --- UC4
    M --- UC6

    A --- UC4
    A --- UC7

    G --- UC1
    G --- UC2
    G --- UC3
    G --- UC7
```

## Use-case Descriptions

| ID | Use Case | Main Actor |
| --- | --- | --- |
| UC01 | Import and update spatial data | GIS Specialist |
| UC02 | Calculate icing susceptibility | GIS Specialist |
| UC03 | View susceptibility map | Campus Users, Maintenance Team, GIS Specialist |
| UC04 | Identify priority maintenance paths | Maintenance Team, University Administration |
| UC05 | Submit hazard report | Campus Users |
| UC06 | Record maintenance activity | Maintenance Team |
| UC07 | Query historical records | University Administration, GIS Specialist |

## Actor Responsibilities

- Campus Users: View potentially hazardous paths and submit icing reports.
- Maintenance Team: Identify priority locations and record winter maintenance activities.
- University Administration: Review maintenance needs and historical records.
- GIS Specialist: Manage spatial data, calculate susceptibility scores and update maps.

Students, university staff and visitors are represented by the Campus Users actor.
