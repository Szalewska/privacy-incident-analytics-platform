CREATE TABLE IF NOT EXISTS countries (
    country_id INTEGER PRIMARY KEY AUTOINCREMENT,
    country_name VARCHAR(100) NOT NULL UNIQUE,
    region VARCHAR(100) NOT NULL
);

CREATE TABLE IF NOT EXISTS incident_types (
    incident_type_id INTEGER PRIMARY KEY AUTOINCREMENT,
    incident_type_name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE IF NOT EXISTS business_units (
    business_unit_id INTEGER PRIMARY KEY AUTOINCREMENT,
    business_unit_name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE IF NOT EXISTS incident_statuses (
    incident_status_id INTEGER PRIMARY KEY AUTOINCREMENT,
    incident_status_name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE IF NOT EXISTS incident_sources (
    incident_source_id INTEGER PRIMARY KEY AUTOINCREMENT,
    incident_source_name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE IF NOT EXISTS control_effectiveness (
    control_effectiveness_id INTEGER PRIMARY KEY AUTOINCREMENT,
    control_effectiveness_name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE IF NOT EXISTS process_criticality (
    process_criticality_id INTEGER PRIMARY KEY AUTOINCREMENT,
    process_criticality_name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE IF NOT EXISTS root_causes (
    root_cause_id INTEGER PRIMARY KEY AUTOINCREMENT,
    root_cause_name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE IF NOT EXISTS risk_levels (
    risk_level_id INTEGER PRIMARY KEY AUTOINCREMENT,
    risk_level_name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE IF NOT EXISTS severities (
    severity_id INTEGER PRIMARY KEY AUTOINCREMENT,
    severity_name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE IF NOT EXISTS departments (
    department_id INTEGER PRIMARY KEY AUTOINCREMENT,
    department_name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE IF NOT EXISTS resolution_owners (
    resolution_owner_id INTEGER PRIMARY KEY AUTOINCREMENT,
    resolution_owner_name VARCHAR(100) NOT NULL,
    department_id INTEGER NOT NULL,

     FOREIGN KEY (department_id)
        REFERENCES departments(department_id)
);

CREATE TABLE IF NOT EXISTS privacy_incidents (
    incident_id INTEGER PRIMARY KEY AUTOINCREMENT,

    -- Foreign Keys
    country_id INT NOT NULL,
    incident_type_id INT NOT NULL,
    business_unit_id INT NOT NULL,
    incident_status_id INT NOT NULL,
    incident_source_id INT NOT NULL,
    control_effectiveness_id INT,
    process_criticality_id INT NOT NULL,
    root_cause_id INT,
    severity_id INT,
    department_id INT NOT NULL,
    resolution_owner_id INT,
    risk_level_id INT,
    
    registration_date DATE NOT NULL,
    incident_date DATE,
    closed_date DATE,
    incident_frequency_last_12m INT,
    financial_impact_usd DECIMAL(12,2),
    customer_impact BOOLEAN,
    regulatory_impact BOOLEAN,
    escalated BOOLEAN,
    records_affected INT,
    regulator_notification_required BOOLEAN,
    sla_breach BOOLEAN,
    resolution_days INT,

    FOREIGN KEY (country_id)
        REFERENCES countries(country_id),

    FOREIGN KEY (incident_type_id)
        REFERENCES incident_types(incident_type_id),

    FOREIGN KEY (business_unit_id)
        REFERENCES business_units(business_unit_id),

    FOREIGN KEY (incident_status_id)
        REFERENCES incident_statuses(incident_status_id),

    FOREIGN KEY (incident_source_id)
        REFERENCES incident_sources(incident_source_id),

    FOREIGN KEY (control_effectiveness_id)
        REFERENCES control_effectiveness(control_effectiveness_id),

    FOREIGN KEY (process_criticality_id)
        REFERENCES process_criticality(process_criticality_id),

    FOREIGN KEY (root_cause_id)
        REFERENCES root_causes(root_cause_id),

    FOREIGN KEY (risk_level_id)
        REFERENCES risk_levels(risk_level_id),

    FOREIGN KEY (severity_id)
        REFERENCES severities(severity_id),

    FOREIGN KEY (department_id)
        REFERENCES departments(department_id),

    FOREIGN KEY (resolution_owner_id)
        REFERENCES resolution_owners(resolution_owner_id)
);