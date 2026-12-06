-- Q01: Number of clinical trials by phase and status

SELECT
    phase_std,
    status,
    COUNT(*) AS total_trials
FROM trials
GROUP BY
    phase_std,
    status
ORDER BY
    phase_std,
    total_trials DESC;