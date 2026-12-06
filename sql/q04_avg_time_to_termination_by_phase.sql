-- Q04: Average Time to Termination by Phase

WITH terminated_trials AS (
    SELECT
        phase_std,
        trial_duration_days
    FROM trials
    WHERE
        status = 'TERMINATED'
        AND trial_duration_days IS NOT NULL
        AND trial_duration_days >= 0
)

SELECT
    phase_std,
    COUNT(*) AS terminated_trials,
    ROUND(AVG(trial_duration_days), 2) AS avg_time_to_termination_days
FROM terminated_trials
GROUP BY phase_std
ORDER BY avg_time_to_termination_days DESC;