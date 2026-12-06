-- Q08: Phase-level Dropout Percentiles
-- Divide dropout rates into 4 percentile groups using NTILE

WITH phase_dropout AS (
    SELECT
        t.nct_id,
        t.phase_std,
        pf.dropout_rate
    FROM trials t
    JOIN participant_flow pf
        ON t.nct_id = pf.nct_id
    WHERE
        t.phase_std IS NOT NULL
        AND pf.dropout_rate IS NOT NULL
),

dropout_percentiles AS (
    SELECT
        nct_id,
        phase_std,
        dropout_rate,
        NTILE(4) OVER (
            PARTITION BY phase_std
            ORDER BY dropout_rate
        ) AS dropout_quartile
    FROM phase_dropout
)

SELECT
    phase_std,
    dropout_quartile,
    COUNT(*) AS total_trials,
    ROUND(MIN(dropout_rate) * 100, 2) AS min_dropout_percent,
    ROUND(AVG(dropout_rate) * 100, 2) AS avg_dropout_percent,
    ROUND(MAX(dropout_rate) * 100, 2) AS max_dropout_percent
FROM dropout_percentiles
GROUP BY
    phase_std,
    dropout_quartile
ORDER BY
    phase_std,
    dropout_quartile;