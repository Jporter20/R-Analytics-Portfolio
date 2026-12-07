# R Analytics Portfolio

Collection of R (and supporting SQL) analytics projects from my work at a consumer lending company, covering collections reporting, customer-communication metrics, complaint analytics, workforce reporting, and forecasting. Each project starts from a business problem, shows the approach, and runs end to end on synthetic sample data.

> **Confidentiality note:** The original work used confidential customer and account data. This repository contains **no production data, credentials, customer information, or internal system names**. Table and field names are generic, and every dataset in `data/` is synthetic.

## Projects

| Project | Business problem | Dashboard / reporting supported |
|---------|------------------|----------------------------------|
| [Collections Portfolio Monitoring](collections-portfolio-monitoring) | Leadership needed daily and month-to-date visibility into how the portfolio was distributed across delinquency buckets, and how charge-offs were assigned to recovery agencies | Collections dashboard |
| [SMS Performance Analytics](sms-performance-analytics) | Leadership needed visibility into inbound text volume, response rates, and response times | Excel workbook of volume, response rates, and response times |
| [Customer Hardship Analysis](customer-hardship-analysis) | During COVID, quantify how much of charge-off volume was associated with job-loss or unemployment notes, to help anticipate whether those customers would fail to repay | COVID-period analysis of charge-offs linked to job-loss notes |
| [Account Lookup Automation](account-lookup-automation) | Replace manual, account-by-account lookups for the compliance team with a repeatable file-in, file-out process | Review-ready Excel file for the compliance team |
| [Origination Date Enrichment](origination-date-enrichment) | Fill in missing account-open dates so age-based reporting was complete | Completed file with account-open dates filled in |
| [Agent Training Hours](agent-training-hours) | There was no visibility into training hours; leaders needed a way to stay on top of training | Automated recurring Excel report for senior managers (COVID period) |
| [Complaints Analytics](complaints-analytics) | Surface complaint themes and merchants with high complaint rates | Table ingested to back a complaints dashboard |
| [Call Volume Forecasting](call-volume-forecasting) | Forecast call volume to support staffing plans | Forecast table and charts |

## Repository structure

```
R-Analytics-Portfolio/
├── README.md
├── install_packages.R
├── data/                          # synthetic sample CSVs + data README
├── docs/                          # supporting images
├── collections-portfolio-monitoring/
├── sms-performance-analytics/
├── customer-hardship-analysis/
├── account-lookup-automation/
├── origination-date-enrichment/
├── agent-training-hours/
├── complaints-analytics/
└── call-volume-forecasting/
```

Each project folder contains a `README.md` (Business Problem → Objective → Approach → Tools → Insights → Impact → Skills) and its script(s).

## How to run

1. `source("install_packages.R")` once.
2. Run any script from the repository root or from inside its project folder. Each script has `use_sample_data <- TRUE` and reads from `data/`.
3. Results are written to an `output/` folder (not tracked in Git).

## Typical workflow behind these projects

1. Pull the relevant population from a loan-servicing system or analytics warehouse (here: a synthetic sample file).
2. Clean and join the data in R: trim IDs, standardize dates, bucket delinquencies, search notes, or build a time series.
3. Calculate the KPI or operational extract.
4. Deliver an Excel workbook, chart, or table that feeds a dashboard or goes to the requesting team.

## Tools

R (`dplyr`, `tidyr`, `lubridate`, `openxlsx`, `ggplot2`, `forecast`, `tm`, `wordcloud`), SQL (MySQL and DB2-style), Excel

## Skills demonstrated

SQL and R for operational reporting, KPI development, text mining, time-series forecasting, report automation, and translating stakeholder questions into repeatable data products.
