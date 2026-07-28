# Database Design

## Entity Relationship Diagram

```mermaid
erDiagram
    COUNTRIES{
        int country_id PK
        string country_name
        string region
    }
    BUSINESS_UNITS{
        int business_unit_id PK
        string business_unit_name
    }
    RISK_CATEGORIES{
        int risk_category_id PK
        string risk_category_name
    }
    INCIDENT_TYPES {
        int incident_type_id PK
        string incident_type_name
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
    PRIVACY_INCIDENTS{
        int incident_id PK
        int country_id FK
        int incident_type_id FK
        int business_unit_id FK
        int risk_category_id FK
        int incident_status_id FK
        int incident_source_id FK
        date incident_date
        int control_effectiveness_id FK
        string process_criticality
        int incident_frequency_last_12m
        int days_open
        decimal financial_impact_usd
        boolean customer_impact
        boolean regulatory_impact
        string root_cause
        string detected_by
        boolean escalated
        string risk_level
        int resolution_days
        int records_affected
        boolean regulator_notification_required
        string severity
        int quarter
        string month
        string department_owner
        string resolution_owner
        boolean sla_breach
    }
    COUNTRIES ||--o{ PRIVACY_INCIDENTS : has
    BUSINESS_UNITS ||--o{ PRIVACY_INCIDENTS : has
    INCIDENT_TYPES ||--o{ PRIVACY_INCIDENTS : has
    RISK_CATEGORIES ||--o{ PRIVACY_INCIDENTS : has
    INCIDENT_STATUSES ||--o{ PRIVACY_INCIDENTS : has
    INCIDENT_SOURCES ||--o{ PRIVACY_INCIDENTS : has
```