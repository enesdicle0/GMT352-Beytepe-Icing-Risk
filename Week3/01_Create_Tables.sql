BEGIN;

CREATE TABLE pedestrian_path (
    path_id SERIAL PRIMARY KEY,
    path_name VARCHAR(150),
    surface_type VARCHAR(50),
    length_m DOUBLE PRECISION NOT NULL
        CHECK (length_m > 0),
    importance_level INTEGER
        CHECK (importance_level BETWEEN 1 AND 5),
    geom GEOMETRY(LineString, 4326) NOT NULL,
    data_source VARCHAR(100) NOT NULL,
    is_synthetic BOOLEAN NOT NULL
);

CREATE TABLE terrain_characteristics (
    terrain_id SERIAL PRIMARY KEY,
    path_id INTEGER NOT NULL UNIQUE
        REFERENCES pedestrian_path(path_id),
    elevation_m DOUBLE PRECISION,
    slope_deg DOUBLE PRECISION
        CHECK (slope_deg BETWEEN 0 AND 90),
    aspect_deg DOUBLE PRECISION
        CHECK (aspect_deg >= 0 AND aspect_deg < 360),
    solar_exposure DOUBLE PRECISION
        CHECK (solar_exposure >= 0),
    is_synthetic BOOLEAN NOT NULL
);

CREATE TABLE weather_record (
    weather_id SERIAL PRIMARY KEY,
    observation_time TIMESTAMP NOT NULL,
    temperature_c DOUBLE PRECISION NOT NULL,
    precipitation_mm DOUBLE PRECISION
        CHECK (precipitation_mm >= 0),
    humidity_pct DOUBLE PRECISION
        CHECK (humidity_pct BETWEEN 0 AND 100),
    data_source VARCHAR(100) NOT NULL,
    is_synthetic BOOLEAN NOT NULL
);

CREATE TABLE risk_assessment (
    assessment_id SERIAL PRIMARY KEY,
    path_id INTEGER NOT NULL
        REFERENCES pedestrian_path(path_id),
    weather_id INTEGER NOT NULL
        REFERENCES weather_record(weather_id),
    assessment_time TIMESTAMP NOT NULL,
    risk_score DOUBLE PRECISION NOT NULL
        CHECK (risk_score BETWEEN 1 AND 5),
    risk_level VARCHAR(20) NOT NULL
        CHECK (risk_level IN (
            'Very Low', 'Low', 'Moderate',
            'High', 'Very High'
        )),
    maintenance_priority VARCHAR(20) NOT NULL
        CHECK (maintenance_priority IN (
            'Low', 'Medium', 'High'
        )),
    is_synthetic BOOLEAN NOT NULL
);

CREATE TABLE maintenance_record (
    maintenance_id SERIAL PRIMARY KEY,
    path_id INTEGER NOT NULL
        REFERENCES pedestrian_path(path_id),
    maintenance_time TIMESTAMP NOT NULL,
    action_type VARCHAR(50) NOT NULL,
    status VARCHAR(20) NOT NULL
        CHECK (status IN (
            'Planned', 'In Progress', 'Completed'
        )),
    notes TEXT,
    is_synthetic BOOLEAN NOT NULL
);

CREATE TABLE hazard_report (
    report_id SERIAL PRIMARY KEY,
    path_id INTEGER NOT NULL
        REFERENCES pedestrian_path(path_id),
    report_time TIMESTAMP NOT NULL,
    hazard_type VARCHAR(50) NOT NULL,
    description TEXT,
    report_status VARCHAR(20) NOT NULL
        CHECK (report_status IN (
            'Pending', 'Verified', 'Resolved'
        )),
    is_synthetic BOOLEAN NOT NULL
);

CREATE INDEX idx_pedestrian_path_geom
ON pedestrian_path USING GIST (geom);

COMMIT;

SELECT table_name
FROM information_schema.tables
WHERE table_schema = 'public'
AND table_name IN (
    'pedestrian_path',
    'terrain_characteristics',
    'weather_record',
    'risk_assessment',
    'maintenance_record',
    'hazard_report'
)
ORDER BY table_name;