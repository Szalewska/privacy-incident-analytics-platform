DROP TABLE IF EXISTS privacy_incident_staging;

-- Staging table definition kept for reference.
-- The staging table is currently created and populated by load_staging.py.
/*
CREATE TABLE privacy_incident_staging (
    incident_type TEXT,
    country TEXT,
    business_unit TEXT,
    department TEXT,
    resolution_owner TEXT,
    incident_source TEXT,
    incident_status TEXT,
    incident_date DATE,
    registration_date DATE,
    closed_date DATE,
    severity TEXT,
    records_affected INT,
    financial_impact_usd DECIMAL(12,2),
    customer_impact BOOLEAN,
    regulatory_impact BOOLEAN,
    regulator_notification_required BOOLEAN,
    escalated BOOLEAN,
    process_criticality TEXT,
    control_effectiveness TEXT,
    incident_frequency_last_12m INT,
    root_cause TEXT,
    resolution_days INT,
    sla_breach BOOLEAN,
    risk_level TEXT
);
*/

-- Load normalized incident data from staging table

INSERT INTO privacy_incidents (
    country_id,
    incident_type_id,
    business_unit_id,
    incident_status_id,
    incident_source_id,
    control_effectiveness_id,
    process_criticality_id,
    root_cause_id,
    severity_id,
    department_id,
    resolution_owner_id,
    risk_level_id,

    registration_date,
    incident_date,
    closed_date,
    incident_frequency_last_12m,
    financial_impact_usd,
    customer_impact,
    regulatory_impact,
    escalated,
    records_affected,
    regulator_notification_required,
    sla_breach,
    resolution_days
)

SELECT
    c.country_id,
    it.incident_type_id,
    bu.business_unit_id,
    ist.incident_status_id,
    src.incident_source_id,
    ce.control_effectiveness_id,
    pc.process_criticality_id,
    rc.root_cause_id,
    sev.severity_id,
    d.department_id,
    ro.resolution_owner_id,
    rl.risk_level_id,

    s.registration_date,
    s.incident_date,
    s.closed_date,
    s.incident_frequency_last_12m,
    s.financial_impact_usd,
    s.customer_impact,
    s.regulatory_impact,
    s.escalated,
    s.records_affected,
    s.regulator_notification_required,
    s.sla_breach,
    s.resolution_days

FROM privacy_incidents_staging s

JOIN countries c
    ON s.country = c.country_name

JOIN incident_types it
    ON s.incident_type = it.incident_type_name

JOIN business_units bu
    ON s.business_unit = bu.business_unit_name

JOIN incident_statuses ist
    ON s.incident_status = ist.incident_status_name

JOIN incident_sources src
    ON s.incident_source = src.incident_source_name

LEFT JOIN control_effectiveness ce
    ON s.control_effectiveness = ce.control_effectiveness_name

JOIN process_criticality pc
    ON s.process_criticality = pc.process_criticality_name

LEFT JOIN root_causes rc
    ON s.root_cause = rc.root_cause_name

LEFT JOIN severities sev
    ON s.severity = sev.severity_name

JOIN departments d
    ON s.department = d.department_name

LEFT JOIN resolution_owners ro
    ON s.resolution_owner = ro.resolution_owner_name
    AND ro.department_id = d.department_id

LEFT JOIN risk_levels rl
    ON s.risk_level = rl.risk_level_name;