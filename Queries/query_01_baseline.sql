-- query_01_baseline.sql (Baseline readmission rate by condition)
SELECT
    measure_name,
    COUNT(*)                                                        AS hospital_count,
    ROUND(AVG(CAST(NULLIF(score, 'Not Available') AS NUMERIC)), 2) AS avg_readmission_rate
FROM cms_hospital_readmissions
WHERE NULLIF(score, 'Not Available') IS NOT NULL
GROUP BY measure_name
ORDER BY avg_readmission_rate DESC;
