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

The script exports a completed file with account-open dates filled in from origination records.

## Tools Used

R (`dplyr`, `openxlsx`), SQL

## Business Impact

The script produces a completed file in which missing account-open dates have been filled from origination funded dates.

## Skills Demonstrated

Data wrangling, SQL, R, file-based workflow automation

## Data

Synthetic: `data/sample_loans_missing_open_date.csv`, `data/sample_originations.csv`. Run `origination_date_enrichment.R`.
