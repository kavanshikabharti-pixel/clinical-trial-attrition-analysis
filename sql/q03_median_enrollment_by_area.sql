-- Q03: Median Enrollment by Therapeutic Area
-- Remove duplicate trial-area combinations before calculating median

WITH unique_trials AS (
    SELECT DISTINCT
        t.nct_id,
        tc.therapeutic_area,
        t.enrollment
    FROM trials t
    JOIN trial_conditions tc
        ON t.nct_id = tc.nct_id
    WHERE
        t.enrollment IS NOT NULL
        AND tc.therapeutic_area IS NOT NULL
),

ranked_trials AS (
    SELECT
        therapeutic_area,
        enrollment,
        ROW_NUMBER() OVER (
            PARTITION BY therapeutic_area
            ORDER BY enrollment
        ) AS row_num,
        COUNT(*) OVER (
            PARTITION BY therapeutic_area
        ) AS total_count
    FROM unique_trials
)

SELECT
    therapeutic_area,
    ROUND(AVG(enrollment), 0) AS median_enrollment
FROM ranked_trials
WHERE row_num IN (
    (total_count + 1) / 2,
    (total_count + 2) / 2
)
GROUP BY therapeutic_area
ORDER BY median_enrollment DESC;