# Logistics Operations Analytics

An end-to-end data analytics project that evaluates shipment performance, delivery efficiency, operational costs and financial contribution using a realistic synthetic logistics dataset. The project combines SQL-based data validation and business analysis, interactive Metabase dashboards, Google Sheets reporting and Google Apps Script email automation.

**Author:** Anjali Sonavane

## Project overview

Logistics companies need to monitor delivery success, returns, delivery delays and operational costs across their distribution networks. This project simulates that business environment and turns raw shipment records into actionable insights for operational decision-making.

The analysis covers **60,000 shipments, 194,904 records, six related tables and eight destination cities** in Maharashtra.

### Business objectives

- Monitor shipment volume, delivery performance and Return to Origin (RTO) rates.
- Identify high-performing and low-performing cities.
- Compare recognized revenue, operational costs and financial contribution.
- Analyze trends and identify areas requiring operational improvement.
- Create dashboards and streamline KPI reporting through email automation.

## Dashboard preview

### Overall logistics performance

![Logistics Operations and Performance Dashboard](dashboard/dashboard.png)

### City-wise operational and financial performance

![City-wise delivery success, RTO, cost and revenue analysis](dashboard/city-performance.png)

The Metabase dashboard is hosted locally during development. Screenshots and a PDF export are provided for offline review when uploaded to the dashboard folder.

## Key performance indicators

| KPI | Result |
| --- | ---: |
| Total shipments | 60,000 |
| Delivery success rate | 86.17% |
| On-time delivery rate | 86.07% |
| Return to Origin (RTO) rate | 9.19% |
| Average successful delivery duration | 1.69 days |
| Average operational cost per shipment | ₹52.34 |

### KPI definitions

- **Delivery success rate:** Delivered shipments / total shipments × 100.
- **RTO rate:** Shipments with RTO status / total shipments × 100.
- **On-time delivery rate:** On-time deliveries / delivered shipments × 100.
- **Average delivery duration:** Average elapsed delivery time for successfully delivered shipments.
- **Cost per shipment:** Total recorded operational cost / total shipments.
- **Financial contribution:** Recognized revenue − recorded operational cost. This is not net profit.

## Tools and technologies

| Tool | Purpose |
| --- | --- |
| MySQL | Relational data storage and SQL analysis |
| MySQL Workbench | Database setup, validation and query execution |
| SQL | Data quality checks, KPI calculations, joins, aggregations and business analysis |
| Metabase | Interactive KPI dashboards and data visualization |
| Google Sheets | City-wise performance reporting and calculated metrics |
| Google Apps Script | Email report generation and reporting workflow automation |
| GitHub | Project documentation and version-controlled source files |

## Dataset overview

The dataset is **synthetic** and designed for analytical practice. It does not represent actual company or customer data.

| Table | Records | Purpose |
| --- | ---: | --- |
| shipments | 60,000 | Shipment status, locations, orders and delivery timestamps |
| delivery_agents | 47 | Agent details and productivity targets |
| delivery_attempts | 72,006 | Successful and unsuccessful delivery attempts |
| hubs | 9 | Distribution hub details and capacity |
| shipment_costs | 60,000 | Recognized revenue and operational cost components |
| customer_complaints | 2,842 | Customer complaints, resolution details and feedback |
| **Total** | **194,904** | |

### Database relationships

The shipments table is the central entity. Each shipment is linked to hub and delivery agent information, a cost record, and associated delivery attempts or complaints.

```mermaid
erDiagram
    HUBS ||--o{ SHIPMENTS : origin
    HUBS ||--o{ SHIPMENTS : destination
    HUBS ||--o{ DELIVERY_AGENTS : assigns
    DELIVERY_AGENTS o|--o{ SHIPMENTS : handles
    SHIPMENTS ||--o{ DELIVERY_ATTEMPTS : has
    DELIVERY_AGENTS ||--o{ DELIVERY_ATTEMPTS : performs
    SHIPMENTS ||--|| SHIPMENT_COSTS : has
    SHIPMENTS ||--o{ CUSTOMER_COMPLAINTS : receives
```

## Project workflow

```mermaid
flowchart LR
    A[Synthetic logistics CSVs] --> B[MySQL database]
    B --> C[SQL validation and analysis]
    C --> D[Metabase dashboard]
    C --> E[Google Sheets KPI report]
    E --> F[Google Apps Script]
    F --> G[Email performance report]
```

### 1. Database creation and data validation

Imported the six related tables into MySQL and performed checks covering:

- Duplicate shipment identifiers and missing values.
- Valid shipment statuses and payment methods.
- Missing delivery timestamps and invalid chronological sequences.
- Negative operational costs and cost-component reconciliation.
- Missing reasons for failed delivery attempts.
- Referential integrity between shipments and financial records.

### 2. SQL business analysis

Used SQL to calculate and analyze overall business KPIs, city-level delivery performance, monthly shipment trends, financial performance and return rates. The analysis includes grouping, joins, aggregations and analytical functions where applicable.

### 3. Metabase dashboard

Created an interactive dashboard with KPI cards and visualizations for:

- Monthly shipment volume trends.
- Shipment status distribution.
- Delivery success rate by destination city.
- RTO rate by destination city.
- Average operational cost per shipment.
- Recognized revenue and operational cost by city.

### 4. Reporting and email automation

Created a city-wise KPI report in Google Sheets with shipment counts, delivery success rates, RTO rates, revenue, operational costs, financial contribution, cost per shipment and performance alerts.

Google Apps Script reads the report, creates a structured performance summary and generates an email report. This helps reduce repetitive manual reporting and supports consistent communication of operational KPIs.

![Google Sheets KPI Report](automation/google_sheets_report.png)

![Automated Email Report](automation/email_report.png)

## Key business insights and recommendations

| Finding | Evidence | Recommended action |
| --- | --- | --- |
| Pune generates the highest revenue | ₹8,68,102 in revenue and 16,043 shipments; delivery success rate of 85.95% | Improve delivery efficiency and evaluate operational costs. |
| Mumbai generates the highest financial contribution | ₹46,165 contribution; ₹49.94 average cost per shipment | Review Mumbai's cost-management and operational practices as potential benchmarks. |
| Chhatrapati Sambhajinagar leads operational performance | 88.28% delivery success and 6.89% RTO, the lowest city-level RTO rate | Study its delivery processes and customer communication practices. |
| Nashik requires priority attention | 78.27% delivery success, 16.66% RTO and a negative contribution of about ₹15,068 | Investigate failed deliveries, COD versus prepaid returns, address confirmation and hub/agent performance. |
| Nagpur has the highest unit cost | ₹60.82 per shipment versus the overall average of ₹52.34 | Examine transport costs, delivery distances and repeated attempts. |
| Shipment demand is increasing | Approximately 12,000 shipments in August 2026 and 20,000 in November 2026, an increase of about 66.7% | Review hub capacity and delivery-agent staffing to prepare for higher demand. |

### City-wise performance comparison

| Destination city | Delivery success rate | RTO rate | Financial contribution |
| --- | ---: | ---: | ---: |
| Chhatrapati Sambhajinagar | 88.28% | 6.89% | ₹24,772 |
| Navi Mumbai | 88.11% | 7.76% | ₹32,902 |
| Solapur | 87.93% | 7.20% | ₹21,341 |
| Mumbai | 87.63% | 8.01% | ₹46,165 |
| Nagpur | 87.63% | 8.16% | ₹38,594 |
| Kolhapur | 87.33% | 7.85% | ₹17,355 |
| Pune | 85.95% | 9.19% | ₹36,843 |
| Nashik | 78.27% | 16.66% | −₹15,068 |

A key takeaway is that **higher revenue does not necessarily translate into higher financial contribution**. Pune leads in revenue, but Mumbai contributes more after recorded operational costs. Nashik's elevated return rate and negative contribution make it an important candidate for deeper analysis.

All findings are observations from the synthetic dataset. Recommended actions are areas for investigation, not proven root causes.

## Repository structure

The following is the intended folder layout for reproducing and reviewing the project.

```text
Logistics-Operations-Analytics/
├── README.md
├── dataset/
│   ├── shipments.csv
│   ├── delivery_agents.csv
│   ├── delivery_attempts.csv
│   ├── hubs.csv
│   ├── shipment_costs.csv
│   └── customer_complaints.csv
├── sql/
│   ├── database_schema.sql
│   ├── data_validation.sql
│   ├── kpi_analysis.sql
│   └── business_analysis.sql
├── dashboard/
│   ├── dashboard.png
│   ├── city-performance.png
│   └── dashboard.pdf
├── documentation/
│   └── Logistics_document.pdf
└── automation/
    ├── google_apps_script.gs
    ├── google_sheets_report.png
    └── email_report.png
```

## How to reproduce the project locally

1. Install MySQL, MySQL Workbench and Metabase.
2. Create the database using the schema SQL file, then import the six CSV files in an order consistent with their foreign keys.
3. Run the validation queries before executing the KPI and business analysis queries.
4. Start Metabase and open `http://localhost:3000`.
5. Connect Metabase to the local MySQL database and recreate the cards and charts using the saved analytical SQL queries and dashboard previews.
6. Export the relevant city-level results to Google Sheets and configure the Apps Script with your own report sheet and recipient address.
7. Test the email report manually before configuring a time-driven trigger if scheduled delivery is desired.

Use your own local credentials. Do not store passwords, access tokens or personal email details in the repository. A live dashboard requires an accessible running Metabase instance and is not hosted by GitHub itself.

## Project documentation

Read the [complete Logistics Operations Analytics project report](documentation/Logistics_document.pdf) for dataset definitions, database relationships, data validation checks, analytical requirements, dashboard screenshots and the reporting workflow.

A [dashboard PDF export](dashboard/dashboard.pdf) can also be reviewed offline.

## Future scope

- Integrate live shipment data using APIs.
- Automate data extraction and transformation processes.
- Implement threshold-based alerts for worsening delivery performance or operational costs.
- Extend the dashboard with hub-level and delivery-agent-level performance analysis.
- Develop predictive models for delivery delays and return risks.

## Conclusion

This project demonstrates the complete data analytics workflow, from relational data preparation and SQL-based analysis to dashboard development, business recommendations and automated reporting. It illustrates how logistics data can support better operational visibility, cost management and performance monitoring.

---

Developed by **Anjali Sonavane** as an independent data analytics portfolio project.
