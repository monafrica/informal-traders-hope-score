# Synthetic Trader Data

This folder contains a fictional dataset created to practice SQL and
Power BI analysis. It does not contain actual interview responses and
must not be interpreted as research findings.

The values and Hope Score categories are illustrative only. They are
not validated measures of resilience or creditworthiness.

See the main repository README for the actual research project.

## Run the SQL Analysis

1. Create a database in PostgreSQL.
2. Run [create_table.sql](create_table.sql) in pgAdmin.
3. Import [synthetic_trader_data.csv](synthetic_trader_data.csv)
   into the new table. Select CSV format and enable the header option.
4. Run the queries in [trader_analysis.sql](trader_analysis.sql).

All data and results are fictional and do not represent research findings.

## Analysis Questions

This demo explores three questions using fictional data:

- How many traders are represented in each business category?
- How do bank account access and mobile money use overlap?
- How does average monthly revenue vary by business category?

These results demonstrate the analysis workflow only. They do not
describe real traders or support conclusions about financial inclusion.

## Tools and Deliverables

- **PostgreSQL and pgAdmin:** Imported and queried the fictional dataset.
- **Power BI Desktop:** Built an interactive dashboard to visualize it.
- **GitHub:** Documented and shared the demo files.

## Open the Power BI Dashboard

1. Download [hope_score_demo.pbix](hope_score_demo.pbix).
2. Open it in Power BI Desktop.
3. Select chart elements to explore the fictional data interactively.

## Validation

PostgreSQL counts were checked against the Power BI dashboard:

- Total records: 40
- No bank account: 32
- Uses mobile money: 34
- Average monthly revenue: $710.00, matching the Excel pivot table.
  
These figures are based on fictional data, not research findings.

## Excel Analysis

[Download the Excel workbook](trader_analysis_demo.xlsx)

The workbook uses a pivot table to summarize fictional trader counts
and average monthly revenue by business type.
