-- Q07: Running Count of Clinical Trial Starts by Year

WITH yearly_starts AS (
    SELECT
        CAST(strftime('%Y', start_date) AS INTEGER) AS start_year,
        COUNT(*) AS trials_started
    FROM trials
    WHERE start_date IS NOT NULL
    GROUP BY CAST(strftime('%Y', start_date) AS INTEGER)
)

SELECT
    start_year,
    trials_started,
    SUM(trials_started) OVER (
        ORDER BY start_year
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS running_total
FROM yearly_starts
ORDER BY start_year;