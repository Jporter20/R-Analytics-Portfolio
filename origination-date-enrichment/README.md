# Origination Date Enrichment

## Business Problem

Some account records had no account-open date, which blocked any reporting that depended on account age. The funded date existed in origination data.

## Objective

Fill the missing open date in a working file by matching loan numbers to origination records.

## Approach

- Read the intake file and trim loan numbers.
- Look up the funded date for those loan numbers from originations.
- Left-join the date, populate the account-open-date field, and export the completed file.

## Dashboard / reporting supported

[TBD: which report or dashboard needed the open dates?]

## Tools Used

R (`dplyr`, `openxlsx`), SQL

## Business Impact

[TBD]

## Skills Demonstrated

Data wrangling, SQL, R, file-based workflow automation

## Data

Synthetic: `data/sample_loans_missing_open_date.csv`, `data/sample_originations.csv`. Run `origination_date_enrichment.R`.
