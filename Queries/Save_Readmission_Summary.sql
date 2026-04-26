COPY (
    WITH national_benchmarks AS (
        SELECT measure_name,
               AVG(CAST(NULLIF(score,'Not Available') AS NUMERIC)) AS national_avg
        FROM cms_hospital_readmissions
        WHERE NULLIF(score,'Not Available') IS NOT NULL
        GROUP BY measure_name
    )
    SELECT h.facility_name, h.state, h.measure_name,
           CAST(NULLIF(h.score,'Not Available') AS NUMERIC) AS hospital_rate,
           ROUND(n.national_avg, 2) AS national_avg,
           ROUND(CAST(NULLIF(h.score,'Not Available') AS NUMERIC) - n.national_avg, 2) AS variance,
           CASE
               WHEN CAST(NULLIF(h.score,'Not Available') AS NUMERIC) > n.national_avg * 1.10 THEN 'High Risk'
               WHEN CAST(NULLIF(h.score,'Not Available') AS NUMERIC) > n.national_avg THEN 'Elevated'
               ELSE 'Within Range'
           END AS risk_tier
    FROM cms_hospital_readmissions h
    JOIN national_benchmarks n ON h.measure_name = n.measure_name
    WHERE NULLIF(h.score,'Not Available') IS NOT NULL
    ORDER BY variance DESC
) TO 'C:/SQL_project/Data/Clean/readmission_summary.csv' CSV HEADER;