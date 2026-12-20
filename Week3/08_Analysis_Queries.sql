-- QUERY 1: Icing susceptibility distribution

WITH levels(level, ord) AS (
    VALUES
        ('Very Low', 1),
        ('Low', 2),
        ('Moderate', 3),
        ('High', 4),
        ('Very High', 5)
)
SELECT
    l.level AS risk_level,
    COUNT(m.path_id) AS path_count,
    ROUND(COALESCE(SUM(m.length_m), 0)::numeric, 2)
        AS length_m,
    ROUND((
        100.0 * COALESCE(SUM(m.length_m), 0)
        / NULLIF((SELECT SUM(length_m)
                  FROM beytepe_risk_map), 0)
    )::numeric, 2) AS length_percentage
FROM levels l
LEFT JOIN beytepe_risk_map m
    ON l.level = m.risk_level
GROUP BY l.level, l.ord
ORDER BY l.ord;


-- QUERY 2: Winter maintenance priorities

SELECT
    maintenance_priority,
    COUNT(*) AS path_count,
    ROUND(SUM(length_m)::numeric, 2) AS length_m,
    ROUND(AVG(risk_score)::numeric, 3) AS mean_score
FROM beytepe_risk_map
GROUP BY maintenance_priority
ORDER BY CASE maintenance_priority
    WHEN 'High' THEN 1
    WHEN 'Medium' THEN 2
    ELSE 3
END;


-- QUERY 3: Ten highest-priority pedestrian paths

SELECT
    path_id,
    path_name,
    ROUND(length_m::numeric, 2) AS length_m,
    importance_level,
    ROUND(risk_score::numeric, 3) AS risk_score,
    risk_level,
    maintenance_priority,
    ROUND((
        0.7*risk_score + 0.3*importance_level
    )::numeric, 3) AS priority_score
FROM beytepe_risk_map
ORDER BY priority_score DESC, path_id
LIMIT 10;


-- QUERY 4: Five most susceptible weather events

SELECT
    w.observation_time,
    w.temperature_c,
    w.precipitation_mm,
    COUNT(*) AS assessed_paths,
    ROUND(AVG(r.risk_score)::numeric, 3)
        AS mean_score
FROM risk_assessment r
JOIN weather_record w
    ON r.weather_id = w.weather_id
WHERE r.is_synthetic = FALSE
GROUP BY
    w.weather_id,
    w.observation_time,
    w.temperature_c,
    w.precipitation_mm
ORDER BY AVG(r.risk_score) DESC, w.weather_id
LIMIT 5;


-- QUERY 5: Simulated maintenance activities

SELECT
    status,
    COUNT(*) AS activity_count,
    ROUND((
        100.0 * COUNT(*) /
        SUM(COUNT(*)) OVER ()
    )::numeric, 2) AS percentage
FROM maintenance_record
WHERE is_synthetic = TRUE
GROUP BY status
ORDER BY activity_count DESC;


-- QUERY 6: Simulated hazard reports

SELECT
    h.report_status,
    COUNT(*) AS report_count,
    ROUND(AVG(r.risk_score)::numeric, 3)
        AS mean_risk_score
FROM hazard_report h
JOIN risk_assessment r
    ON h.path_id = r.path_id
WHERE h.is_synthetic = TRUE
  AND r.is_synthetic = TRUE
GROUP BY h.report_status
ORDER BY report_count DESC;
