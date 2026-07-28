# Database Design 

## Entity Relationship Diagram


```mermaid
erDiagram
    COUNTRIES {
        int country_id PK
        string country_name
        string region
    }

    INCIDENT_TYPES {
        int incident_type_id PK
        string incident_type_name
    }

    BUSINESS_UNITS {
        int business_unit_id PK
        string business_unit_name
    }

    RISK_CATEGORIES {
        int risk_category_id PK
        string risk_category_name
    }

    INCIDENT_STATUSES {
        int incident_status_id PK
        string incident_status_name
    }

    INCIDENT_SOURCES {
        int incident_source_id PK
        string incident_source_name
    }

    CONTROL_EFFECTIVENESS {
        int control_effectiveness_id PK
        string control_effectiveness_name
    }

    PROCESS_CRITICALITY {
        int process_criticality_id PK
        string process_criticality_name
    }

    ROOT_CAUSES {
        int root_cause_id PK
        string root_cause_name
    }

    DETECTED_BY {
        int detected_by_id PK
        string detected_by_name
    }

    RISK_LEVELS {
        int risk_level_id PK
        string risk_level_name
    }

    SEVERITIES {
        int severity_id PK
        string severity_name
    }

    DEPARTMENT_OWNERS {
        int department_owner_id PK
        string department_owner_name
    }

    RESOLUTION_OWNERS {
        int resolution_owner_id PK
        string resolution_owner_name
    }

    PRIVACY_INCIDENTS {
        int incident_id PK

        int country_id FK
        int incident_type_id FK
        int business_unit_id FK
        int risk_category_id FK
        int incident_status_id FK
        int incident_source_id FK
        int control_effectiveness_id FK
        int process_criticality_id FK
        int root_cause_id FK
        int detected_by_id FK
        int risk_level_id FK
        int severity_id FK
        int department_owner_id FK
        int resolution_owner_id FK

        date registration_date
        date incident_date
        date closed_date

        int incident_frequency_last_12m
        decimal financial_impact_usd
        int records_affected

        boolean customer_impact
        boolean regulatory_impact
        boolean escalated
        boolean regulator_notification_required
        boolean sla_breach
    }

    COUNTRIES ||--o{ PRIVACY_INCIDENTS : has
    INCIDENT_TYPES ||--o{ PRIVACY_INCIDENTS : has
    BUSINESS_UNITS ||--o{ PRIVACY_INCIDENTS : has
    RISK_CATEGORIES ||--o{ PRIVACY_INCIDENTS : has
    INCIDENT_STATUSES ||--o{ PRIVACY_INCIDENTS : has
    INCIDENT_SOURCES ||--o{ PRIVACY_INCIDENTS : has
    CONTROL_EFFECTIVENESS ||--o{ PRIVACY_INCIDENTS : has
    PROCESS_CRITICALITY ||--o{ PRIVACY_INCIDENTS : has
    ROOT_CAUSES ||--o{ PRIVACY_INCIDENTS : has
    DETECTED_BY ||--o{ PRIVACY_INCIDENTS : has
    RISK_LEVELS ||--o{ PRIVACY_INCIDENTS : has
    SEVERITIES ||--o{ PRIVACY_INCIDENTS : has
    DEPARTMENT_OWNERS ||--o{ PRIVACY_INCIDENTS : has
    RESOLUTION_OWNERS ||--o{ PRIVACY_INCIDENTS : has
```
