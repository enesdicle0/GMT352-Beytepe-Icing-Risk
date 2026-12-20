BEGIN;

WITH paths AS (
    SELECT
        r.gid,
        to_jsonb(r) AS attributes,
        d.geom AS geom
    FROM public.osm_paths_raw AS r
    CROSS JOIN LATERAL
        ST_Dump(
            ST_CollectionExtract(
                ST_Force2D(r.geom), 2
            )
        ) AS d
),
measured_paths AS (
    SELECT *,
        ST_Length(geom::geography) AS length_m
    FROM paths
)
INSERT INTO pedestrian_path (
    path_name,
    surface_type,
    length_m,
    importance_level,
    geom,
    data_source,
    is_synthetic
)
SELECT
    LEFT(
        COALESCE(
            NULLIF(attributes->>'name', ''),
            'OSM Path ' || gid
        ), 150
    ),
    LEFT(
        COALESCE(
            NULLIF(attributes->>'surface', ''),
            'Unknown'
        ), 50
    ),
    length_m,
    NULL,
    geom,
    'OpenStreetMap',
    FALSE
FROM measured_paths
WHERE length_m > 0
AND NOT EXISTS (
    SELECT 1
    FROM pedestrian_path
    WHERE data_source = 'OpenStreetMap'
    AND is_synthetic = FALSE
);

COMMIT;

SELECT
    COUNT(*) AS real_path_count,
    ROUND(SUM(length_m)::numeric, 2) AS total_length_m,
    ROUND((SUM(length_m)/1000)::numeric, 3) AS total_length_km
FROM pedestrian_path
WHERE is_synthetic = FALSE;