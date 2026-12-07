# Complaints Analytics

## Business Problem

Compliance and leadership needed to understand what customers were complaining about and which merchants drove the most complaints relative to their size, so training and merchant follow-up could be targeted.

## Objective

- Mine complaint descriptions for the most frequent terms in credit-reporting categories.
- Build a merchant scorecard: complaints, open accounts, complaints as a percent of open accounts, percent closed, and average days to resolve.

## Approach

**Text mining** (`complaints_text_mining.R`)

- Filter to credit-reporting complaint categories.
- Clean the text (lowercase; remove numbers, stop words, punctuation, extra whitespace).
- Rank term frequency, then produce a word cloud and top-10 bar chart.

**Merchant scorecard** (`merchant_complaints_summary.R`)

- Keep the last 90 days of merchant-experience complaints (vendor/dealer experience, missing merchandise).
- Aggregate by merchant: complaint count, closed count, percent closed, average days to resolve for closed complaints.
- Join prior-month-end open accounts and express complaints as a percent of open accounts.

## Dashboard / reporting supported

[TBD: confirm — did these feed a complaints or QA dashboard? Related work loaded multi-tab QA workbooks and the complaints report into warehouse tables for dashboards; say whether you want that pipeline described here.]

## Tools Used

R (`tm`, `SnowballC`, `wordcloud`, `RColorBrewer`, `dplyr`)

## Key Insights

[TBD: themes you saw or how scorecard results were used. The sample output is synthetic.]

## Business Impact

[TBD: e.g. training or merchant outreach this supported.]

## Skills Demonstrated

Text mining, complaint analytics, operational scorecards, R, data visualization

## Data

Synthetic: `data/sample_complaint_descriptions.csv`, `data/sample_merchant_complaints.csv`, `data/sample_merchant_open_accounts.csv`.
