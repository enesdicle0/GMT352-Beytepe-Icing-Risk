BEGIN;

-- Assess actual paths during cold and wet hours

WITH scores AS (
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
    FROM pedestrian_path p
    JOIN terrain_characteristics t
        ON p.path_id = t.path_id
    CROSS JOIN weather_record w
    WHERE p.is_synthetic = FALSE
      AND t.is_synthetic = FALSE
      AND w.is_synthetic = FALSE
      AND w.temperature_c <= 0
      AND w.precipitation_mm > 0
      AND w.humidity_pct IS NOT NULL
      AND t.solar_exposure IS NOT NULL
      AND p.importance_level IS NOT NULL
)
INSERT INTO risk_assessment (
    path_id,
    weather_id,
    assessment_time,
    risk_score,
    risk_level,
    maintenance_priority,
    is_synthetic
)
SELECT
    s.path_id,
    s.weather_id,
    s.observation_time,
    s.score,
    icing_level(s.score),
    maintenance_level(s.score, s.importance_level),
    FALSE
FROM scores s
WHERE NOT EXISTS (
    SELECT 1
    FROM risk_assessment r
    WHERE r.path_id = s.path_id
      AND r.weather_id = s.weather_id
      AND r.is_synthetic = FALSE
);

-- Spatial view for the highest mean susceptibility event

CREATE OR REPLACE VIEW beytepe_risk_map AS
WITH reference_event AS (
    SELECT weather_id
    FROM risk_assessment
    WHERE is_synthetic = FALSE
    GROUP BY weather_id
    ORDER BY AVG(risk_score) DESC, weather_id
    LIMIT 1
)
SELECT
    p.path_id,
    p.path_name,
    p.length_m,
    p.importance_level,
    t.elevation_m,
    t.slope_deg,
    t.aspect_deg,
    t.solar_exposure,
    r.weather_id,
    r.assessment_time,
    w.temperature_c,
    w.precipitation_mm,
    w.humidity_pct,
    r.risk_score,
    r.risk_level,
    r.maintenance_priority,
    p.geom
FROM risk_assessment r
JOIN pedestrian_path p ON r.path_id = p.path_id
JOIN terrain_characteristics t ON p.path_id = t.path_id
JOIN weather_record w ON r.weather_id = w.weather_id
JOIN reference_event e ON r.weather_id = e.weather_id
WHERE r.is_synthetic = FALSE
  AND p.is_synthetic = FALSE;

DO $$
BEGIN
    IF EXISTS (
        SELECT 1 FROM pg_roles
        WHERE rolname = 'beytepe_qgis'
    ) THEN
        GRANT SELECT ON beytepe_risk_map
        TO beytepe_qgis;
    END IF;
END $$;

COMMIT;

-- Result verification

SELECT
    COUNT(*) AS assessment_count,
    COUNT(DISTINCT path_id) AS assessed_paths,
    COUNT(DISTINCT weather_id) AS weather_events,
    ROUND(AVG(risk_score)::numeric, 3) AS mean_score,
    ROUND(MAX(risk_score)::numeric, 3) AS max_score
FROM risk_assessment
WHERE is_synthetic = FALSE;
