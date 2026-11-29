# FinTrust 360 – Financial Customer Complaints & Response Analytics
<img width="1345" height="745" alt="Dashboard1" src="https://github.com/user-attachments/assets/f2772693-54ca-4317-8ba1-f791177b3408" />

## Project overview
An end-to-end portfolio project using fictional financial-service complaint records to investigate complaint volume, customer issues and response performance. Coverage: 1 October 2025 to 15 October 2026.

## Tools
- Microsoft Excel / Power Query: data cleaning and validation
- MySQL Workbench / MySQL 8: relational storage and SQL analysis
- Power BI Desktop / DAX: interactive reporting

## Data preparation
- Original dataset: 5,000 rows, 14 columns.
- Removed 25 duplicate complaint IDs; retained 4,975 unique records.
- Represented missing state values as `Unknown` (49 records in cleaned data).
- Standardized financial product labels and response fields; converted date fields.
- Added `response_time_days`; preserved missing response fields for all 310 open cases.
- Cleaned dataset: 4,975 rows, 15 columns.

## Verified KPIs
| Metric | Result |
|---|---:|
| Total complaints | 4,975 |
| Open complaints | 310 |
| Closed complaints | 4,665 |
| Timely closed responses | 4,202 |
| Late closed responses | 463 |
| Timely response rate | 90.08% |
| Average response time | 8.76 days |

Timely rate = timely closed complaints / closed complaints with known Yes/No status. Average response time uses valid closed-case response days; open cases are excluded from both measures.

## SQL analysis
The SQL script covers total volume, monthly trends, product and issue counts, company and state counts, timely response rate, average response days, status counts and additional company/product breakdowns.

## Power BI dashboard specification
Five KPI cards; monthly trend line; product and top-five issue bar charts; company timely-rate bar chart; date, company and product slicers. Calendar-to-complaints relationship uses received date. Suggested conditional colors: teal >=90%, amber 85–<90%, red <85%; illustrative thresholds only.

Dashboard screenshot (add after exporting): `powerbi/dashboard.png`.

## Key findings
1. **Complaint concentration:** Credit cards (1,191) and checking or savings accounts (1,054) account for 45.13% of all complaints.
2. **Recurring customer issues:** Unexpected fees lead with 545 complaints (10.95%), followed by account access (337) and fraudulent charges (307).
3. **Response performance:** 4,202 of 4,665 closed complaints received timely responses (90.08%); 463 were late. Average response time was 8.76 days.
4. **Company performance gap:** OakBridge Services leads at 94.14% (562/597). Atlas Consumer Finance (81.80%, 481/588) and Cedar Finance (81.91%, 462/564) have the lowest timely rates.
5. **Volume trend and backlog:** May 2026 had the highest monthly volume (433). October 2026 has 212 complaints but covers only 15 days. At the dataset cutoff, 310 complaints (6.23%) remained open.

## Recommendations
1. **Reduce fee-related complaints:** Review fee disclosures, billing explanations and dispute workflows. Track unexpected-fee complaints monthly.
2. **Improve response operations:** Prioritize overdue cases and review Atlas and Cedar workflows. Introduce deadline alerts and track timely rate, late counts and response days.
3. **Manage open cases proactively:** Create an aging queue using received and due dates, assign owners and escalate cases approaching deadlines. Monitor backlog and overdue open cases weekly.

## Repository structure (target)
```text
FinTrust-360/
├── data/
│   ├── lecture-file.csv
│   ├── cleaned_complaints.csv
│   └── cleaned_complaints.xlsx
├── sql/
│   ├── complaint_analysis.sql
│   └── restore_open_complaints.sql
├── powerbi/
│   ├── FinTrust_360.pbix
│   └── dashboard.png
├── reports/
│   └── FinTrust_360_Final_Report.pdf
├── README.md
└── AI_USAGE.md
```

## Reproduce the analysis
1. Inspect the original CSV and cleaned workbook; review cleaning decisions.
2. Create the database/table using the SQL script and import the cleaned CSV once. Preserve NULL response fields; use the repair script only if open rows are missing.
3. Run the analytical queries and reconcile totals with the KPI table.
4. Import the cleaned CSV into Power BI, set data types, create a Calendar table and relationship, and build the DAX measures and visuals.
5. Test slicers, save the PBIX and export a dashboard screenshot.

## Limitations
Fictional training data, not evidence about real financial institutions. Complaint volume is not a complaint rate without customer/exposure denominators. Timely response does not establish satisfaction or resolution quality. October 2026 is partial. No official service targets are implied.

## Project status
CSV metrics verified; final PBIX, screenshot, SQL execution results and cleaning log should be checked by the project author before publication. Add the actual GitHub repository URL to the submission once published.

## AI disclosure
See [AI_USAGE.md](AI_USAGE.md).
