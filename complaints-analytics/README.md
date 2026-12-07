# Complaints Analytics

## Business Problem

Compliance and leadership needed to understand what customers were complaining about and which merchants drove the most complaints relative to their size, so training and merchant follow-up could be targeted.

## Objective

- Mine complaint descriptions for the most frequent terms in credit-reporting categories.
- Build a merchant scorecard: complaints, open accounts, complaints as a percent of open accounts, percent closed, and average days to resolve.
- Build and load a clean table of this data in R so it could be ingested to back a complaints dashboard.

## Approach

**Text mining** (`complaints_text_mining.R`)

- Filter to credit-reporting complaint categories.
- Clean the text (lowercase; remove numbers, stop words, punctuation, extra whitespace).
- Rank term frequency, then produce a word cloud and top-10 bar chart.

**Merchant scorecard** (`merchant_complaints_summary.R`)

- Keep the last 90 days of merchant-experience complaints (vendor/dealer experience, missing merchandise).
- Aggregate by merchant: complaint count, closed count, percent closed, average days to resolve for closed complaints.
- Join prior-month-end open accounts and express complaints as a percent of open accounts.

**Dashboard table**

R was used to clean and structure the complaint data and load a table that was ingested to back the complaints dashboard.

## Dashboard / reporting supported

A complaints dashboard, backed by a clean table built and loaded in R.

## Tools Used

R (`tm`, `SnowballC`, `wordcloud`, `RColorBrewer`, `dplyr`)

## Key Insights

Original findings are not published here. The sample output in this repository is synthetic and is included only to demonstrate the workflow.

## Business Impact

The R work built and loaded a clean table that was ingested to back a complaints dashboard.

## Skills Demonstrated

Text mining, complaint analytics, operational scorecards, data engineering in R, data visualization

## Data

Synthetic: `data/sample_complaint_descriptions.csv`, `data/sample_merchant_complaints.csv`, `data/sample_merchant_open_accounts.csv`.
