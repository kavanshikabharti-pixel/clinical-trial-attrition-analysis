-- Q05: Clinical Trial Termination Reason Breakdown

WITH reason_summary AS (
    SELECT
        reason_category,
        COUNT(*) AS total_terminated_trials
    FROM termination_reasons
    WHERE reason_category IS NOT NULL
    GROUP BY reason_category
)

SELECT
    reason_category,
    total_terminated_trials,
    ROUND(
        100.0 * total_terminated_trials /
        SUM(total_terminated_trials) OVER (),
        2
    ) AS percentage
FROM reason_summary
ORDER BY total_terminated_trials DESC;