-- Top 10 highest risk hospitals per condition (RANK)
SELECT *
FROM (
    SELECT
        facility_name,
        state,
        measure_name,
        CAST(NULLIF(score, 'Not Available') AS NUMERIC) AS hospital_rate,
        RANK() OVER (
            PARTITION BY measure_name
            ORDER BY CAST(NULLIF(score, 'Not Available') AS NUMERIC) DESC
        ) AS risk_rank
    FROM cms_hospital_readmissions
    WHERE NULLIF(score, 'Not Available') IS NOT NULL
) ranked
WHERE risk_rank <= 10
ORDER BY measure_name, risk_rank;