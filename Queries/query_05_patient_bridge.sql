-- Patient 30-day readmission rate by condition
SELECT
    diag_1                                                        AS condition_category,
    COUNT(*)                                                      AS total_encounters,
    SUM(CASE WHEN readmitted = '<30' THEN 1 ELSE 0 END)          AS readmitted_30day,
    ROUND(
        100.0 * SUM(CASE WHEN readmitted = '<30' THEN 1 ELSE 0 END)
        / COUNT(*), 2
    )                                                             AS readmit_rate_pct
FROM patient_encounters
GROUP BY diag_1
ORDER BY readmit_rate_pct DESC;