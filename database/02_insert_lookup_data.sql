-- Countries

INSERT INTO countries (
    country_id,
    country_name,
    region
)
VALUES
    (1, 'United States', 'North America'),
    (2, 'India', 'Asia'),
    (3, 'Poland', 'Europe'),
    (4, 'Germany', 'Europe'),
    (5, 'United Kingdom', 'Europe'),
    (6, 'Canada', 'North America');

-- Business Units

INSERT INTO business_units (
    business_unit_id,
    business_unit_name
)
VALUES
    (1, 'Compliance'),
    (2, 'Customer Operations'),
    (3, 'Customer Services'),
    (4, 'Technology'),
    (5, 'Risk Management');

-- Risk Categories

INSERT INTO risk_categories (
    risk_category_id,
    risk_category_name
)
VALUES
    (1, 'Data Privacy'),
    (2, 'Cybersecurity'),
    (3, 'Regulatory Compliance'),
    (4, 'Operational Risk'),
    (5, 'Third-Party Risk');

-- Incident Types

INSERT INTO incident_types (
    incident_type_id,
    incident_type_name
)
VALUES
    (1, 'Unauthorized Access'),
    (2, 'Data Breach'),
    (3, 'Email Misdelivery'),
    (4, 'Lost or Stolen Device'),
    (5, 'Incorrect Data Disclosure'),
    (6, 'Phishing Attack'),
    (7, 'System Misconfiguration'),
    (8, 'Insider Error'),
    (9, 'Unauthorized Data Modification');

-- Incident Statuses

INSERT INTO incident_statuses (
    incident_status_id,
    incident_status_name
)
VALUES
    (1, 'Open'),
    (2, 'In Progress'),
    (3, 'Closed');

-- Incident Sources

INSERT INTO incident_sources (
    incident_source_id,
    incident_source_name
)
VALUES
    (1, 'Employee Report'),
    (2, 'Customer Complaint'),
    (3, 'Internal Audit'),
    (4, 'Automated Monitoring'),
    (5, 'Third-Party Notification');

-- Control Effectiveness

INSERT INTO control_effectiveness (
    control_effectiveness_id,
    control_effectiveness_name
)
VALUES
    (1, 'Effective'),
    (2, 'Partially Effective'),
    (3, 'Ineffective');

-- Process Criticality

INSERT INTO process_criticality (
    process_criticality_id,
    process_criticality_name
)
VALUES
    (1, 'Low'),
    (2, 'Medium'),
    (3, 'High');

-- Root Causes

INSERT INTO root_causes (
    root_cause_id,
    root_cause_name
)
VALUES
    (1, 'Human Error'),
    (2, 'Vendor Issue'),
    (3, 'System Issue'),
    (4, 'Training Gap'),
    (5, 'Process Gap');

-- Risk Levels

INSERT INTO risk_levels (
    risk_level_id,
    risk_level_name
)
VALUES
    (1, 'Low'),
    (2, 'Medium'),
    (3, 'High');

-- Severities

INSERT INTO severities (
    severity_id,
    severity_name
)
VALUES
    (1, 'Minor'),
    (2, 'Moderate'),
    (3, 'Major'),
    (4, 'Critical');

-- Departments

INSERT INTO departments (
    department_id,
    department_name
)
VALUES
    (1, 'Technology'),
    (2, 'Customer Operations'),
    (3, 'Customer Services'),
    (4, 'Compliance'),
    (5, 'Risk Management');

-- Resolution Owners

INSERT INTO resolution_owners (
    resolution_owner_name,
    department_id
)
VALUES

-- Technology (department_id = 1)
('Michael Johnson', 1),
('Sarah Miller', 1),
('David Anderson', 1),
('Jessica Brown', 1),
('Christopher Wilson', 1),
('Amanda Davis', 1),
('Matthew Moore', 1),
('Ashley Taylor', 1),
('Ryan Thomas', 1),
('Lauren White', 1),
('Joshua Martin', 1),
('Megan Clark', 1),
('Andrew Lewis', 1),
('Nicole Walker', 1),
('Brandon Hall', 1),

-- Customer Operations (department_id = 2)
('Emily Harris', 2),
('Daniel Young', 2),
('Olivia King', 2),
('Justin Allen', 2),
('Stephanie Wright', 2),
('Nathan Scott', 2),
('Rachel Green', 2),
('Kyle Adams', 2),
('Heather Baker', 2),
('Kevin Nelson', 2),

-- Customer Services (department_id = 3)
('Brittany Carter', 3),
('Tyler Mitchell', 3),
('Rebecca Perez', 3),
('Jonathan Roberts', 3),
('Amber Turner', 3),
('Eric Phillips', 3),
('Courtney Evans', 3),
('Zachary Collins', 3),

-- Compliance (department_id = 4)
('Jennifer Campbell', 4),
('Benjamin Parker', 4),
('Victoria Edwards', 4),
('Adam Stewart', 4),
('Melissa Morris', 4),
('Patrick Rogers', 4),
('Christina Reed', 4),

-- Risk Management (department_id = 5)
('Brian Cook', 5),
('Samantha Morgan', 5),
('Sean Bell', 5),
('Erin Murphy', 5),
('Jason Bailey', 5),
('Kelly Rivera', 5),
('Aaron Cooper', 5),
('Natalie Richardson', 5),
('Jeremy Cox', 5),
('Laura Howard', 5);

