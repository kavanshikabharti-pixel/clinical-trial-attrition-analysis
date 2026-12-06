
# Data Cleaning Log

## C-07: Therapeutic Area Mapping

**Objective:** Map clinical trial conditions to therapeutic areas
using a keyword dictionary.

### Methodology
- Used the cleaned_conditions column.
- Created a keyword dictionary for therapeutic areas.
- Applied a classification function to assign therapeutic areas.
- Unmatched records were classified as Other.
- Reviewed unmatched conditions and refined the keyword dictionary.

### Sample Validation Results

- Sample size: 1,000 records
- Mapped trials: 851
- Unmapped trials: 149
- Mapping percentage: 85.1%
- PRD target: At least 85%

### Status
The 85% mapping target was achieved on the 1,000-record
sample. Full dataset validation is still pending.

### Note
The keyword dictionary and classification rules require
documentation and review before full dataset processing.


## C-08: Termination Reason Categories

**Objective:** Categorize free-text trial stopping reasons
using regular expressions.

### Categories
- Enrollment/Accrual
- Funding
- Business/Strategic
- Safety
- Efficacy/Futility
- Other

### Methodology
- Selected TERMINATED, WITHDRAWN and SUSPENDED trials.
- Checked missing stopping reasons.
- Applied regex patterns to classify available text.
- Unmatched and missing reasons were assigned to Other.
- A separate reason_missing flag identifies missing source text.

### Sample Validation
- Total stopped trials: 145
- Missing reasons: 6
- Classified records: 145
- Categories used: Enrollment/Accrual, Funding, Business/Strategic, Safety, Efficacy/Futility, Other

### Status
Sample-level classification completed.
Full dataset validation is pending.


### C-08 Final Sample Validation

- Total stopped trials: 145
- Missing stopping reasons: 6
- Available stopping reasons: 139
- Efficacy/Futility priority correction applied.
- All six PRD categories validated.
- Classification is sample-level; full dataset validation pending.

#### Final category counts

reason_category
Other                 47
Enrollment/Accrual    36
Business/Strategic    20
Funding               16
Safety                14
Efficacy/Futility     12


## C-10: Participant Dropout Rate

### Methodology
- Used participant-flow results data.
- Summed STARTED participants across arms in the first period.
- Summed COMPLETED participants across arms in the last period.
- Calculated dropout_rate = 1 - (completed / started).
- Retained records where started > 0 and dropout rate is between 0 and 1.

### Sample Validation
- Total sample records: 1000
- Records with participant-flow data: 240
- Valid dropout records: 238
- Excluded records: 762

### Status
Sample-level calculation tested.
Full dataset validation is pending.


## C-01: Column Missingness Audit and Retention Decision

**Date:** 2026-11-26

### Full Dataset Audit
- Total records audited: 95,754
- Total unique columns identified: 137
- Columns retained: 58
- Columns marked for dropping: 79

### Retention Rules
- Columns with more than 40% missing values were marked as drop candidates.
- PRD key fields were retained regardless of missing percentage.
- Additional analysis-critical fields were retained to support C-08 and C-10.

### Required Fields Retained
- NCT ID
- Overall status
- Study phase
- Start date
- Completion date
- Primary completion date

### Additional Analysis-Critical Fields Retained
- Why stopped (C-08 stopping-reason analysis)
- Study type
- Enrollment count
- Conditions
- Participant-flow groups (C-10)
- Participant-flow periods (C-10)

### Output
- Full audit: `full_dataset_column_audit.csv`
- Final decisions: `C01_final_column_decisions.csv`

**Status:** Column audit and retention decisions completed.
**Note:** Original raw JSON files have not been modified. Actual column removal and cleaned dataset generation are pending.


### C-01 Actual Cleaning and Verification

**Status: COMPLETED**

- Processed all 96 input files batch-wise.
- Total records processed: 95,754.
- Retained 58 columns consistently across all output files.
- 79 columns removed from the processed output.
- Original raw JSON files preserved.

### Output Verification
- Cleaned files verified: 96
- Total records verified: 95,754
- Unique NCT IDs: 95,754
- Duplicate NCT IDs: 0
- Missing NCT IDs: 0
- Schema errors: 0

**Verification Result: PASSED**

Output folder: `data/processed/c01_cleaned_batches`
Summary: `data/processed/C01_cleaning_summary.json`


## C-02: Date Parsing and Verification

**Status: COMPLETED**

### Dataset
- Total records processed: 95,754
- Total batches processed: 96
- Processing errors: 0

### Date Conversion Results

| Date column | Month-only converted | Full dates preserved | Missing |
|---|---:|---:|---:|
| Start date | 29,128 | 66,626 | 0 |
| Completion date | 34,311 | 60,548 | 895 |
| Primary completion date | 34,693 | 61,023 | 38 |

### Assumption
Registry dates provided in YYYY-MM format were converted to YYYY-MM-01.
This represents the first day of the reported month.

### Verification
- Files verified: 96
- Records verified: 95,754
- Invalid parsed dates: 0
- Verification errors: 0
- Original date columns preserved.
- Parsed date columns added with the _parsed suffix.
- Missing dates were not imputed.

**Verification Result: PASSED**

Output folder: `data/processed/c02_date_parsed_batches`
Summary: `data/processed/C02_date_parsing_summary.json`


## C-03: Derive Trial and Enrollment Duration

**Status: COMPLETED**

### Transformation
- Calculated `trial_duration_days` = completion date - start date.
- Calculated `enrollment_duration_days` = primary completion date - start date.
- Negative durations were set to null.
- Durations greater than 20 calendar years were set to null.
- Missing source dates remained missing.
- Original date columns were preserved.

### Processing Results
- Input: `c02_date_parsed_batches`
- Output: `c03_duration_batches`
- Files processed: 96
- Total records processed: 95,754
- Negative trial durations: 0
- Trial durations over 20 years: 78
- Missing trial durations: 895
- Negative enrollment durations: 0
- Enrollment durations over 20 years: 29
- Missing enrollment durations: 38
- Processing errors: 0

### Verification Results
- Files checked: 96
- Total records checked: 95,754
- Trial duration mismatches: 0
- Enrollment duration mismatches: 0
- Negative trial durations after cleaning: 0
- Negative enrollment durations after cleaning: 0
- Verification errors: 0

**Verification Result: PASSED**



## C-04: Median Imputation of Missing Numeric Fields

**Status: COMPLETED**

### Method
- Missing numeric values were imputed using the median within the same phase group.
- Original phase combinations were preserved for grouping.
- Boolean indicator fields were excluded from median imputation.
- Original non-missing values were preserved.
- Separate Boolean imputation flags were added.

### Fields Imputed

| Field | Imputed Values | Imputation Flag |
|---|---:|---|
| Enrollment count | 42 | enrollment_count_imputed |
| Trial duration | 973 | trial_duration_days_imputed |
| Enrollment duration | 67 | enrollment_duration_days_imputed |

### Phase-wise Medians

| Phase | Enrollment Count | Trial Duration | Enrollment Duration |
|---|---:|---:|---:|
| PHASE2 | 50 | 989 | 757 |
| PHASE1|PHASE2 | 40 | 1095 | 884 |
| PHASE3 | 212 | 914 | 754 |
| PHASE2|PHASE3 | 90 | 836 | 716 |

### Processing
- Input: data/processed/c03_duration_batches
- Output: data/processed/c04_imputed_batches
- Total records: 95,754
- Batch files processed: 96
- Processing errors: 0

### Independent Verification
- Input and output file counts matched.
- All 95,754 records were checked.
- All 1,082 imputed values were verified.
- No imputed values remained missing.
- Original non-missing values remained unchanged.
- All imputation flags were verified.
- Verification errors: 0

**Result: C-04 VERIFICATION PASSED**




## C-05: Phase Standardization

**Status: COMPLETED**

### Objective
Standardize clinical trial phase values according to PRD rule C-05.

### Transformation
- Converted phase values to uppercase.
- Replaced Roman numerals III and II with 3 and 2.
- Removed spaces, hyphens, and underscores for matching.
- Standardized phase values using the PRD regex-based mapping rules.
- Added a new column: `phase_std`.
- Preserved the original phase column.
- Retained `PHASE1_2` for later filtering; it was not removed in this step.

### Standardized Phase Counts
| Standardized Phase | Records |
|---|---:|
| PHASE2 | 47,870 |
| PHASE1_2 | 13,731 |
| PHASE3 | 28,393 |
| PHASE2_3 | 5,760 |
| **Total** | **95,754** |

### Processing Details
- Input: `data/processed/c04_imputed_batches`
- Output: `data/processed/c05_phase_standardized_batches`
- Files processed: 96
- Records processed: 95,754
- Unmatched phase values: 0
- Processing errors: 0

### Independent Verification
- Input files checked: 96
- Output files checked: 96
- Records verified: 95,754
- Standardized phase counts matched expected counts.
- Original phase values remained unchanged.
- Verification errors: 0

**Verification Result: PASSED**

C-05 phase standardization is completed and independently verified.



## C-06: Standardize Conditions

**Status: COMPLETED**

### Objective
Standardize clinical trial condition names according to PRD rule C-06.

### Transformation Rules
- Converted condition names to lowercase.
- Removed leading and trailing whitespace and punctuation.
- Split condition items containing the pipe (|) delimiter.
- Preserved commas because they can be part of condition names.
- Removed duplicate conditions within each record while preserving order.
- Preserved the original conditions column.
- Added a new column: `conditions_std`.

### Audit Findings
- Files audited: 96
- Records audited: 95,754
- Records with list-based conditions: 95,754
- Missing conditions: 0
- Original condition items: 168,444
- Items containing commas: 9,399
- Items containing pipes: 1

### Processing Results
- Input: `data/processed/c05_phase_standardized_batches`
- Output: `data/processed/c06_conditions_standardized_batches`
- Files processed: 96
- Records processed: 95,754
- Condition items after standardization: 168,445
- Unique standardized conditions: 37,072
- Processing errors: 0

### Independent Verification
- Input files checked: 96
- Output files checked: 96
- Records verified: 95,754
- Standardized condition items: 168,445
- Empty conditions: 0
- Invalid format: 0
- Original conditions remained unchanged.
- Verification errors: 0

**Verification Result: PASSED**

C-06 condition standardization is completed and independently verified.


## C-07: Therapeutic Area Mapping — Completed

- Input: c06_conditions_standardized_batches
- Output: c07_therapeutic_area_batches
- Total records processed: 95,754
- Batch files processed: 96
- Keyword dictionary: 269 keywords across 21 categories
- Records mapped: 77,130
- Records assigned Other: 18,624
- Mapping coverage: 80.55%
- PRD target: At least 85% (not achieved)
- Multiple-area matches identified: 16,981
- Primary area assignment: First matching condition; dictionary order used to resolve category ties.
- Audit: C07_mapping_audit.csv
- Summary: C07_mapping_summary.json

Independent verification:
- 95,754 unique NCT IDs
- Missing NCT IDs: 0
- Duplicate NCT IDs: 0
- Missing therapeutic areas: 0
- Invalid therapeutic areas: 0
- Batch count mismatches: 0
- Verification status: PASS

Note: Mapping coverage is below the PRD target. Unmapped records remain Other rather than being forced into unrelated categories.


## C-08: Why Stopped Classification

- Input: `data/processed/c07_therapeutic_area_batches`
- Output: `data/processed/c08_why_stopped_batches`
- Total records processed: 95,754
- Total batch files processed: 96
- Records with non-empty whyStopped: 12,453
- Records with missing whyStopped: 83,301
- Distinct non-empty reasons identified during audit: 9,405

### Classification Results

| Category | Records |
|---|---:|
| Enrollment/Accrual | 3,590 |
| Business/Strategic | 1,325 |
| Funding | 832 |
| Safety | 652 |
| Efficacy/Futility | 650 |
| Other | 5,404 |

- Missing reasons were retained as null.
- Non-empty reasons were classified using regex keyword rules.
- Original whyStopped values were preserved.
- Audit file: `C08_whyStopped_value_audit.csv`

### Independent Verification

- Input files: 96
- Output files: 96
- Total records: 95,754
- Unique NCT IDs: 95,754
- Missing IDs: 0
- ID/record errors: 0
- Original reason errors: 0
- Category errors: 0
- Verification status: PASS


## C-09: Deduplication by NCT ID

- Input: `data/processed/c08_why_stopped_batches`
- Output: `data/processed/c09_deduplicated_batches`
- Total records audited: 95,754
- Unique NCT IDs: 95,754
- Duplicate NCT IDs: 0
- Missing update dates: 0
- Duplicate records removed: 0
- Update date field checked: `protocolSection.statusModule.lastUpdatePostDateStruct.date`
- No duplicate records were found, so all records were retained.
- Total output batch files: 96

### Independent Verification

- Input files: 96
- Output files: 96
- Files with differences: 0
- SHA-256 file comparison: PASS
- Verification status: PASS


## C-10: Dropout Rate Calculation

- Input: c09_deduplicated_batches
- Output: c10_dropout_batches
- Total trials processed: 95,754
- Participant flow available: 26,668
- Valid dropout records: 26,386
- Trials without participant flow: 69,086
- Invalid rates/counts: 282
- Formula: dropout_rate = 1 - (completed / started)
- Started: first-period STARTED counts summed across arms.
- Completed: last-period COMPLETED counts summed across arms.
- Valid records require started > 0 and dropout_rate between 0 and 1.
- Invalid or missing dropout rates are stored as null.
- Separate participant_flow.csv created with 26,386 valid records.
- Output contains 96 JSON batches and 95,754 trial records.

### Independent Verification
- Input files: 96
- Output files: 96
- Records checked: 95,754
- Participant flow CSV rows: 26,386
- Missing NCT IDs: 0
- Duplicate NCT IDs: 0
- Calculation mismatches: 0
- Verification: PASS

