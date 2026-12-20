BEGIN;

-- Reproducible sample data
SELECT setseed(0.52);

-- 1. Synthetic pedestrian paths

WITH sample_paths AS (
    SELECT
        i,
        ST_MakeLine(
            ST_SetSRID(ST_MakePoint(
                32.700 + ((i-1) % 20)*0.0003,
                39.840 + ((i-1)/20)*0.0003
            ), 4326),
            ST_SetSRID(ST_MakePoint(
                32.700 + ((i-1) % 20)*0.0003 + 0.00015,
                39.840 + ((i-1)/20)*0.0003 + 0.00012
            ), 4326)
        ) AS geom
    FROM generate_series(1, 200) AS i
)
INSERT INTO pedestrian_path (
    path_name, surface_type, length_m,
    importance_level, geom, data_source,
    is_synthetic
)
SELECT
    'TEST_PATH_' || LPAD(i::text, 3, '0'),
    (ARRAY['Asphalt', 'Concrete', 'Paving stones',
           'Gravel'])[(i % 4)+1],
    ST_Length(geom::geography),
    (i % 5)+1,
    geom,
    'Synthetic test data',
    TRUE
FROM sample_paths
WHERE NOT EXISTS (
    SELECT 1 FROM pedestrian_path
    WHERE is_synthetic = TRUE
);

-- 2. Synthetic terrain characteristics

INSERT INTO terrain_characteristics (
    path_id, elevation_m, slope_deg, aspect_deg,
    solar_exposure, is_synthetic
)
SELECT
    path_id,
    ROUND((990 + random()*90)::numeric, 2),
    ROUND((random()*18)::numeric, 2),
    ROUND((random()*359)::numeric, 2),
    ROUND(random()::numeric, 3),
    TRUE
FROM pedestrian_path p
WHERE p.is_synthetic = TRUE
AND NOT EXISTS (
    SELECT 1 FROM terrain_characteristics t
    WHERE t.path_id = p.path_id
);

-- 3. Synthetic weather records

INSERT INTO weather_record (
    observation_time, temperature_c,
    precipitation_mm, humidity_pct,
    data_source, is_synthetic
)
SELECT
    TIMESTAMP '2026-02-01 00:00:00'
        + (i-1)*INTERVAL '1 hour',
    ROUND((-12 + random()*20)::numeric, 1),
    ROUND((random()*4)::numeric, 2),
    ROUND((45 + random()*55)::numeric, 1),
    'Synthetic test data',
    TRUE
FROM generate_series(1, 200) AS i
WHERE NOT EXISTS (
    SELECT 1 FROM weather_record
    WHERE is_synthetic = TRUE
);

-- 4. Icing susceptibility scoring functions

CREATE OR REPLACE FUNCTION icing_score(
    temp DOUBLE PRECISION,
    precip DOUBLE PRECISION,
    humidity DOUBLE PRECISION,
    solar DOUBLE PRECISION
)
RETURNS DOUBLE PRECISION
LANGUAGE SQL IMMUTABLE STRICT
AS $$
    SELECT 1.0 + 4.0 * (
        0.35 * LEAST(1.0, GREATEST(0.0, (2-temp)/8))
        + 0.25 * LEAST(1.0, GREATEST(0.0, precip/2))
        + 0.10 * LEAST(1.0, GREATEST(0.0, (humidity-60)/40))
        + 0.30 * LEAST(1.0, GREATEST(0.0, 1-solar))
    );
$$;

CREATE OR REPLACE FUNCTION icing_level(
    score DOUBLE PRECISION
)
RETURNS TEXT
LANGUAGE SQL IMMUTABLE STRICT
AS $$
    SELECT CASE
        WHEN score < 1.8 THEN 'Very Low'
        WHEN score < 2.6 THEN 'Low'
        WHEN score < 3.4 THEN 'Moderate'
        WHEN score < 4.2 THEN 'High'
        ELSE 'Very High'
    END;
$$;

CREATE OR REPLACE FUNCTION maintenance_level(
    score DOUBLE PRECISION,
    importance INTEGER
)
RETURNS TEXT
LANGUAGE SQL IMMUTABLE STRICT
AS $$
    SELECT CASE
        WHEN 0.7*score + 0.3*importance >= 3.7
            THEN 'High'
        WHEN 0.7*score + 0.3*importance >= 2.5
            THEN 'Medium'
        ELSE 'Low'
    END;
$$;

-- 5. Synthetic risk assessments

WITH p AS (
    SELECT *,
        ROW_NUMBER() OVER (ORDER BY path_id) AS rn
    FROM pedestrian_path
    WHERE is_synthetic = TRUE
),
w AS (
    SELECT *,
        ROW_NUMBER() OVER (ORDER BY weather_id) AS rn
    FROM weather_record
    WHERE is_synthetic = TRUE
),
scores AS (
    SELECT
        p.path_id,
        w.weather_id,
        w.observation_time,
        p.importance_level,
        icing_score(
            w.temperature_c,
            w.precipitation_mm,
            w.humidity_pct,
            t.solar_exposure
        ) AS score
    FROM p
    JOIN w ON p.rn = w.rn
    JOIN terrain_characteristics t
        ON p.path_id = t.path_id
)
INSERT INTO risk_assessment (
    path_id, weather_id, assessment_time,
    risk_score, risk_level,
    maintenance_priority, is_synthetic
)
SELECT
    path_id, weather_id, observation_time,
    score, icing_level(score),
    maintenance_level(score, importance_level),
    TRUE
FROM scores
WHERE NOT EXISTS (
    SELECT 1 FROM risk_assessment
    WHERE is_synthetic = TRUE
);

-- 6. Synthetic maintenance activities

INSERT INTO maintenance_record (
    path_id, maintenance_time, action_type,
    status, notes, is_synthetic
)
SELECT
    path_id,
    assessment_time + INTERVAL '1 hour',
    'Salting',
    CASE
        WHEN path_id % 3 = 0 THEN 'Completed'
        WHEN path_id % 3 = 1 THEN 'Planned'
        ELSE 'In Progress'
    END,
    'Simulated maintenance activity',
    TRUE
FROM risk_assessment
WHERE is_synthetic = TRUE
AND NOT EXISTS (
    SELECT 1 FROM maintenance_record
    WHERE is_synthetic = TRUE
);

-- 7. Synthetic hazard reports

INSERT INTO hazard_report (
    path_id, report_time, hazard_type,
    description, report_status, is_synthetic
)
SELECT
    path_id,
    assessment_time,
    'Potential icing',
    'Artificial report for database testing',
    CASE
        WHEN path_id % 3 = 0 THEN 'Resolved'
        WHEN path_id % 3 = 1 THEN 'Pending'
        ELSE 'Verified'
    END,
    TRUE
FROM risk_assessment
WHERE is_synthetic = TRUE
AND NOT EXISTS (
    SELECT 1 FROM hazard_report
    WHERE is_synthetic = TRUE
);

COMMIT;

-- Record count verification

SELECT 'pedestrian_path' AS table_name,
    COUNT(*) AS synthetic_count
FROM pedestrian_path WHERE is_synthetic

UNION ALL
SELECT 'terrain_characteristics', COUNT(*)
FROM terrain_characteristics WHERE is_synthetic

UNION ALL
SELECT 'weather_record', COUNT(*)
FROM weather_record WHERE is_synthetic

UNION ALL
SELECT 'risk_assessment', COUNT(*)
FROM risk_assessment WHERE is_synthetic

UNION ALL
SELECT 'maintenance_record', COUNT(*)
FROM maintenance_record WHERE is_synthetic

UNION ALL
SELECT 'hazard_report', COUNT(*)
FROM hazard_report WHERE is_synthetic;
