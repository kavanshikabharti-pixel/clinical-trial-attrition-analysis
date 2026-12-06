-- Q02: Overall Clinical Trial Termination Rate

SELECT
    COUNT(*) AS total_trials,

    SUM(
        CASE
            WHEN status = 'TERMINATED' THEN 1
            ELSE 0
        END
    ) AS terminated_trials,

    ROUND(
        100.0 * SUM(
            CASE
                WHEN status = 'TERMINATED' THEN 1
                ELSE 0
            END
        ) / COUNT(*),
        2
    ) AS termination_rate_percent

FROM trials;