CREATE TABLE countries (
    country_id INT PRIMARY KEY AUTO_INCREMENT,
    country_name VARCHAR(100) NOT NULL UNIQUE,
    region VARCHAR(100) NOT NULL
);

CREATE TABLE incident_types (
    incident_type_id INT PRIMARY KEY AUTO_INCREMENT,
    incident_type_name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE business_units (
    business_unit_id INT PRIMARY KEY AUTO_INCREMENT,
    business_unit_name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE risk_categories (
    risk_category_id INT PRIMARY KEY AUTO_INCREMENT,
    risk_category_name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE incident_statuses (
    incident_status_id INT PRIMARY KEY AUTO_INCREMENT,
    incident_status_name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE incident_sources (
    incident_source_id INT PRIMARY KEY AUTO_INCREMENT,
    incident_source_name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE control_effectiveness (
    control_effectiveness_id INT PRIMARY KEY AUTO_INCREMENT,
    control_effectiveness_name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE process_criticality (
    process_criticality_id INT PRIMARY KEY AUTO_INCREMENT,
    process_criticality_name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE root_causes (
    root_cause_id INT PRIMARY KEY AUTO_INCREMENT,
    root_cause_name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE detected_by (
    detected_by_id INT PRIMARY KEY AUTO_INCREMENT,
    detected_by_name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE risk_levels (
    risk_level_id INT PRIMARY KEY AUTO_INCREMENT,
    risk_level_name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE severities (
    severity_id INT PRIMARY KEY AUTO_INCREMENT,
    severity_name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE department_owners (
    department_owner_id INT PRIMARY KEY AUTO_INCREMENT,
    department_owner_name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE resolution_owners (
    resolution_owner_id INT PRIMARY KEY AUTO_INCREMENT,
    resolution_owner_name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE privacy_incidents (
    -- Foreign Keys
    incident_id INT PRIMARY KEY AUTO_INCREMENT,
    country_id INT NOT NULL,
    incident_type_id INT NOT NULL,
    business_unit_id INT NOT NULL,
    risk_category_id INT NOT NULL,
    incident_status_id INT NOT NULL,
    incident_source_id INT NOT NULL,
    control_effectiveness_id INT,
    process_criticality_id INT NOT NULL,
    root_cause_id INT,
    detected_by_id INT NOT NULL,
    severity_id INT,
    department_owner_id INT,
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

    FOREIGN KEY (country_id)
        REFERENCES countries(country_id),

    FOREIGN KEY (incident_type_id)
        REFERENCES incident_types(incident_type_id),

    FOREIGN KEY (business_unit_id)
        REFERENCES business_units(business_unit_id),

    FOREIGN KEY (risk_category_id)
        REFERENCES risk_categories(risk_category_id),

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

    FOREIGN KEY (detected_by_id)
        REFERENCES detected_by(detected_by_id),

    FOREIGN KEY (risk_level_id)
        REFERENCES risk_levels(risk_level_id),

    FOREIGN KEY (severity_id)
        REFERENCES severities(severity_id),

    FOREIGN KEY (department_owner_id)
        REFERENCES department_owners(department_owner_id),

    FOREIGN KEY (resolution_owner_id)
        REFERENCES resolution_owners(resolution_owner_id)
);