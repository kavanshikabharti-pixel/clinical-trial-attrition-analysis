-- Q06: Top 10 Therapeutic Areas by Dropout Rate
-- Minimum 20 unique trials per therapeutic area

WITH unique_trial_area AS (
    SELECT DISTINCT
        pf.nct_id,
        tc.therapeutic_area,
        pf.dropout_rate
    FROM participant_flow pf
    JOIN trial_conditions tc
        ON pf.nct_id = tc.nct_id
    WHERE tc.therapeutic_area IS NOT NULL
),

area_dropout AS (
    SELECT
        therapeutic_area,
        COUNT(*) AS total_trials,
        AVG(dropout_rate) AS avg_dropout_rate
    FROM unique_trial_area
    GROUP BY therapeutic_area
    HAVING COUNT(*) >= 20
),

ranked_areas AS (
    SELECT
        therapeutic_area,
        total_trials,
        ROUND(avg_dropout_rate * 100, 2)
            AS avg_dropout_rate_percent,
        RANK() OVER (
            ORDER BY avg_dropout_rate DESC
        ) AS area_rank
    FROM area_dropout
)

SELECT
    area_rank,
    therapeutic_area,
    total_trials,
    avg_dropout_rate_percent
FROM ranked_areas
WHERE area_rank <= 10
ORDER BY area_rank;