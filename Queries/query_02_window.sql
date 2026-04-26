-- Each hospital vs its state average (window function)
SELECT
    facility_name,
    state,
    measure_name,
    CAST(NULLIF(score, 'Not Available') AS NUMERIC) AS hospital_rate,
    ROUND(AVG(CAST(NULLIF(score, 'Not Available') AS NUMERIC))
        OVER (PARTITION BY state, measure_name), 2)  AS state_avg,
    ROUND(CAST(NULLIF(score, 'Not Available') AS NUMERIC) -
        AVG(CAST(NULLIF(score, 'Not Available') AS NUMERIC))
        OVER (PARTITION BY state, measure_name), 2)  AS variance_from_state
FROM cms_hospital_readmissions
WHERE NULLIF(score, 'Not Available') IS NOT NULL
ORDER BY variance_from_state DESC;