# Customer Hardship Analysis

## Business Problem

Leadership wanted to know how much of charge-off volume was associated with customers who had lost a job. There was no field for hardship reason, so the signal had to come from free-text account notes.

## Objective

Estimate the share of charged-off accounts, and of charge-off balance, that had a recent note mentioning job loss or unemployment, to inform collections and hardship strategy.

[TBD: your existing SQL portfolio README frames this around COVID. Confirm whether to keep that context.]

## Approach

- Search the prior three months of account notes for phrases such as "lost job" and "unemployed".
- Keep the distinct customer and account keys of matching notes (in production this was written to an indexed working table).
- Left-join those keys to charge-offs in the reporting month.
- Calculate the charge-off balance and account count with a hardship note, and each as a percent of the total.

## Dashboard / reporting supported

[TBD: confirm — one-time leadership analysis or part of a recurring report?]

## Tools Used

R (`dplyr`, `lubridate`), SQL

## Key Insights

[TBD: any result you can share, qualitatively or as a rounded figure you're comfortable publishing. The sample output is synthetic and not a real result.]

## Business Impact

[TBD: how collections or risk used the finding.]

## Skills Demonstrated

SQL, R, text search, portfolio risk analysis, KPI reporting

## Data

Synthetic: `data/sample_account_notes.csv`, `data/sample_charge_offs.csv`. Run `hardship_charge_off.R`.
