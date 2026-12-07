# Customer Hardship Analysis

## Business Problem

During COVID, leadership wanted to anticipate whether customers who reported losing their jobs would fail to repay their loans. There was no field for hardship reason, so the signal had to come from free-text account notes. This analysis quantified how much of charge-off volume was associated with notes mentioning job loss or unemployment.

## Objective

Estimate the share of charged-off accounts, and of charge-off balance, that had a recent note mentioning job loss or unemployment, to help assess repayment risk among customers who reported job loss during COVID.

## Approach

- Search the prior three months of account notes for phrases such as "lost job" and "unemployed".
- Keep the distinct customer and account keys of matching notes (in production this was written to an indexed working table).
- Left-join those keys to charge-offs in the reporting month.
- Calculate the charge-off balance and account count with a hardship note, and each as a percent of the total.

## Dashboard / reporting supported

This was a COVID-period analysis. The script produces a summary of charge-off counts and balances associated with job-loss or unemployment notes.

## Tools Used

R (`dplyr`, `lubridate`), SQL

## Key Insights

Original findings are not published here. The sample output in this repository is synthetic and is included only to demonstrate the workflow.

## Business Impact

This COVID-period analysis was done so leadership could better anticipate whether customers who said they had lost their jobs would not pay. The script produces a summary of the share of charge-off accounts and balances associated with those notes.

## Skills Demonstrated

SQL, R, text search, portfolio risk analysis, KPI reporting

## Data

Synthetic: `data/sample_account_notes.csv`, `data/sample_charge_offs.csv`. Run `hardship_charge_off.R`.
