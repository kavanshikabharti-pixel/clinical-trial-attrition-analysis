
PRAGMA foreign_keys = ON;

CREATE TABLE IF NOT EXISTS trials (
    nct_id TEXT PRIMARY KEY,
    title TEXT,
    phase_std TEXT,
    status TEXT,
    intervention_type TEXT,
    sponsor_class TEXT,
    enrollment INTEGER,
    start_date TEXT,
    primary_completion_date TEXT,
    completion_date TEXT,
    trial_duration_days REAL,
    duration_imputed INTEGER,
    has_results INTEGER
);

CREATE TABLE IF NOT EXISTS trial_conditions (
    nct_id TEXT NOT NULL,
    condition_clean TEXT NOT NULL,
    therapeutic_area TEXT,
    PRIMARY KEY (nct_id, condition_clean),
    FOREIGN KEY (nct_id) REFERENCES trials(nct_id)
);

CREATE TABLE IF NOT EXISTS sites (
    site_id INTEGER PRIMARY KEY AUTOINCREMENT,
    nct_id TEXT NOT NULL,
    facility TEXT,
    city TEXT,
    country TEXT,
    latitude REAL,
    longitude REAL,
    FOREIGN KEY (nct_id) REFERENCES trials(nct_id)
);

CREATE TABLE IF NOT EXISTS participant_flow (
    nct_id TEXT PRIMARY KEY,
    started INTEGER,
    completed INTEGER,
    dropout_rate REAL,
    FOREIGN KEY (nct_id) REFERENCES trials(nct_id)
);

CREATE TABLE IF NOT EXISTS termination_reasons (
    nct_id TEXT PRIMARY KEY,
    why_stopped_raw TEXT,
    reason_category TEXT,
    FOREIGN KEY (nct_id) REFERENCES trials(nct_id)
);
