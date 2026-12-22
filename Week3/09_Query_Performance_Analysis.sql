-- GMT 352   Beytepe Campus pedestrian icing and winter maintenance
-- Query performance analysis, Week 3
-- Enes Dicle
--
-- Open this file in pgAdmin 4, connected to beytepe_icing_risk on PostgreSQL 15.
-- Use the data and view from scripts 01 to 07. The six queries match script 08.
-- For each query, select one complete block from EXPLAIN or EXPLAIN ANALYZE
-- through the final semicolon and press F5. Repeat for the other block.
-- EXPLAIN displays an estimated plan. EXPLAIN ANALYZE runs the SELECT and
-- reports the measured plan. All twelve statements are read-only.
--
-- Measurements from the pgAdmin session on 22 December 2026
-- One run per query. Timings can vary on a new run. Cost is in planner units.
-- Row counts refer to the final output of each query.
--
-- Query   Total cost   Est. rows   Actual rows   Planning (ms)   Execution (ms)
-- Q1       1072.91           5             5           1.975           13.752
-- Q2        536.70           3             2           0.606            5.552
-- Q3        536.96          10            10           1.268            7.182
-- Q4        381.32           5             5           0.345            5.206
-- Q5          6.13           3             3           0.125            0.154
-- Q6        220.44           3             3           0.187            3.075


-- Q1  Icing susceptibility distribution
-- The plan reads the risk map for both the class totals and the network length.
-- The left join keeps all five classes, including four with zero paths.

-- Q1A  Estimated plan
EXPLAIN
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

-- Q1B  Measured plan
EXPLAIN ANALYZE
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


-- Q2  Winter maintenance priorities
-- GroupAggregate produced two groups from 308 paths. Only High and Medium
-- occurred at the selected hour. The planner estimated three groups.

-- Q2A  Estimated plan
EXPLAIN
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

-- Q2B  Measured plan
EXPLAIN ANALYZE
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


-- Q3  Ten highest-priority pedestrian paths
-- The outer sort used top-N heapsort (27 kB) to retain 10 of 308 paths.

-- Q3A  Estimated plan
EXPLAIN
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

-- Q3B  Measured plan
EXPLAIN ANALYZE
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


-- Q4  Five most susceptible weather events
-- The hash join returned 10,472 assessments. HashAggregate produced 34 hourly
-- groups, compared with 944 estimated. The final limit returned five hours.

-- Q4A  Estimated plan
EXPLAIN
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

-- Q4B  Measured plan
EXPLAIN ANALYZE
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


-- Q5  Simulated maintenance activities
-- A sequential scan read the test maintenance records. HashAggregate grouped
-- them by status and WindowAgg supplied the total used for the percentages.

-- Q5A  Estimated plan
EXPLAIN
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

-- Q5B  Measured plan
EXPLAIN ANALYZE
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


-- Q6  Simulated hazard reports
-- The scan excluded 10,472 non-synthetic assessments. The hash join matched
-- 200 test rows, compared with 79 estimated, before grouping by report status.

-- Q6A  Estimated plan
EXPLAIN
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

-- Q6B  Measured plan
EXPLAIN ANALYZE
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
