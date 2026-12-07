# Account Lookup Automation

## Business Problem

The compliance team regularly needed account details for a list of loan numbers. Looking them up one at a time was slow and invited copy errors.

## Objective

Automate the search: read a file of loan numbers, retrieve charge-off date, last payment date, and last payment amount, and return a review-ready Excel file.

## Approach

- Read the intake list and trim whitespace from loan numbers.
- Look up the matching accounts (in production, one SQL query using an `IN` list; here, a join to a sample table).
- Export the results for the requesting team.

## Dashboard / reporting supported

[TBD: confirm whether this was compliance support only, or also QA work feeding a QA dashboard.]

## Tools Used

R (`dplyr`, `openxlsx`), SQL, Excel

## Business Impact

[TBD: e.g. time saved or how often it ran. Only add what you can stand behind.]

## Skills Demonstrated

Process automation, SQL, R, Excel delivery, compliance operations support

## Data

Synthetic: `data/sample_account_lookup_input.csv`, `data/sample_loan_accounts.csv`. Run `account_lookup.R`.
