-- State-level Count of High Risk hospitals
WITH national_benchmarks AS (
    SELECT
        measure_name,
        AVG(CAST(NULLIF(score, 'Not Available') AS NUMERIC)) AS national_avg
    FROM cms_hospital_readmissions
    WHERE NULLIF(score, 'Not Available') IS NOT NULL
    GROUP BY measure_name
),
hospital_scored AS (
    SELECT
        h.state,
        CASE
            WHEN CAST(NULLIF(h.score, 'Not Available') AS NUMERIC) 
                > n.national_avg * 1.10 THEN 'High Risk'
            WHEN CAST(NULLIF(h.score, 'Not Available') AS NUMERIC) 
                > n.national_avg THEN 'Elevated'
            ELSE 'Within Range'
        END AS risk_tier
    FROM cms_hospital_readmissions h
    JOIN national_benchmarks n ON h.measure_name = n.measure_name
    WHERE NULLIF(h.score, 'Not Available') IS NOT NULL
)
SELECT
    state,
    COUNT(*) FILTER (WHERE risk_tier = 'High Risk')    AS high_risk_count,
    COUNT(*) FILTER (WHERE risk_tier = 'Elevated')     AS elevated_count,
    COUNT(*) FILTER (WHERE risk_tier = 'Within Range') AS within_range_count,
    COUNT(*)                                            AS total
FROM hospital_scored
GROUP BY state
ORDER BY high_risk_count DESC
LIMIT 15;