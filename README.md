# Clinical Trial Attrition Analysis

## 1. Project Overview

This project analyzes clinical trial data to understand trial
termination, dropout patterns, therapeutic areas, and trial phases.

The project uses Python, Pandas, SQLite, SQL, and Power BI.

## 2. Dataset Overview

- Total clinical trial records: 95,754
- Unique NCT IDs: 95,754
- Raw JSON batch files: 96
- Raw data is preserved without modification.

## 3. Data Cleaning and Transformation

The cleaning process includes:

- Column selection and data audit
- Date parsing
- Trial duration calculation
- Missing-value imputation
- Phase standardization
- Condition standardization
- Therapeutic area mapping
- Termination reason classification
- Duplicate ID verification
- Participant flow and dropout rate calculation

Detailed documentation:
`docs/cleaning_log.md`

## 4. Database Design

Database: SQLite

Database file: `trials.db`

The database contains five tables:

1. trials
2. trial_conditions
3. sites
4. participant_flow
5. termination_reasons

Primary and foreign key relationships are documented in:

`docs/erd_diagram.png`

Schema SQL file:

`sql/schema.sql`

## 5. Database Record Counts

| Table | Records |
|---|---:|
| trials | 95,754 |
| trial_conditions | 168,445 |
| sites | 1,707,714 |
| participant_flow | 26,386 |
| termination_reasons | 12,453 |

## 6. SQL Analysis

Eight SQL queries were developed:

- Q01: Trials by phase and status
- Q02: Overall termination rate
- Q03: Median enrollment by therapeutic area
- Q04: Average time to termination by phase
- Q05: Termination reason breakdown
- Q06: Top 10 therapeutic areas by dropout rate
- Q07: Running count of trial starts by year
- Q08: Phase-level dropout percentiles

The queries use CTEs, window functions, RANK,
ROW_NUMBER, and NTILE.

## 7. Query Exports

All query results are exported as CSV files
inside `data/exports/`.

- q01_result.csv
- q02_result.csv
- q03_result.csv
- q04_result.csv
- q05_result.csv
- q06_result.csv
- q07_result.csv
- q08_result.csv

All eight SQL query results were independently
cross-checked against Pandas calculations.

## 8. Tools Used

- Python
- Pandas
- NumPy
- Jupyter Notebook
- SQLite
- SQL
- Power BI Desktop

## 9. Important Assumptions and Limitations

- Multiple intervention types are combined using `|`.
- Trial-level therapeutic areas are repeated across
  the corresponding condition rows.
- Trial duration is calculated using available trial dates.
  Q04 uses this duration as a proxy for time to termination.
- Therapeutic area mapping coverage is 80.55%.
  Unmapped records are classified as Other.
- Future and unusual source dates are retained rather
  than silently removed.
- Dropout rate is calculated as:
  1 - (completed / started)

## 10. Project Structure

clinical-trial-attrition-analysis/
|
|-- data/
|   |-- raw/
|   |-- processed/
|   |-- exports/
|
|-- docs/
|   |-- cleaning_log.md
|   |-- erd_diagram.png
|
|-- sql/
|   |-- schema.sql
|   |-- q01 to q08 SQL files
|
|-- 01_extract.ipynb
|-- 02_clean_transform.ipynb
|-- 03_database_design.ipynb
|-- trials.db
|-- README.md