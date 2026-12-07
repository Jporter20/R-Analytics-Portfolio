# Data

All files here are **synthetic**, generated for demonstration. They mimic the column layout the scripts expect. They are not real accounts, customers, balances, messages, or complaints, and they do not describe any real company.

| File | Used by |
|------|---------|
| `sample_portfolio_snapshot.csv` | collections-portfolio-monitoring (`delinquency_bucket_mix.R`) |
| `sample_charge_off_accounts.csv` | collections-portfolio-monitoring (`charge_off_assignment.R`) |
| `sample_sms_log.csv` | sms-performance-analytics |
| `sample_account_notes.csv`, `sample_charge_offs.csv` | customer-hardship-analysis |
| `sample_account_lookup_input.csv`, `sample_loan_accounts.csv` | account-lookup-automation |
| `sample_loans_missing_open_date.csv`, `sample_originations.csv` | origination-date-enrichment |
| `sample_agent_summary.csv` | agent-training-hours |
| `sample_complaint_descriptions.csv` | complaints-analytics (text mining) |
| `sample_merchant_complaints.csv`, `sample_merchant_open_accounts.csv` | complaints-analytics (merchant scorecard) |
| `sample_call_volume.csv` | call-volume-forecasting |

Because the data is made up, results (percentages, forecasts, word frequencies) are illustrative only and say nothing about real performance.
