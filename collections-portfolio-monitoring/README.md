# Collections Portfolio Monitoring

## Business Problem

The collections team and leadership needed a reliable, repeatable view of delinquency: what share of the performing portfolio sat in each delinquency bucket each day and month to date, and how charged-off accounts were being assigned to recovery agencies. Without a consistent calculation, the collections dashboard could not show whether delinquency was shifting between buckets or whether charged-off accounts were being left unassigned.

## Objective

Produce the delinquency-bucket and charge-off-assignment metrics that fed a **collections dashboard**, so collections and marketing leaders could see bucket mix trends and decide where to focus repayment efforts and recovery.

## Approach

- Snapshot the portfolio by date and **exclude charged-off accounts** from the performing-portfolio mix.
- Group balances and account counts into delinquency buckets: current, 1–29, 30–59, 60–89, and 90+ days past due.
- Calculate each bucket's percent of total balance and of total accounts, by day and month to date.
- For charge-offs in a chosen window, flag assigned vs. unassigned to a recovery agency, excluding fraud and bankruptcy accounts, and separately list unassigned accounts with a do-not-solicit flag.
- Export Excel workbooks that load into the dashboard.

Definition used in reporting: **charge-off rate** = charge-offs ÷ originations from the same origination month.

## Files

| File | Purpose |
|------|---------|
| `delinquency_bucket_mix.R` | Daily and month-to-date bucket mix from the portfolio snapshot (runs on sample data) |
| `charge_off_assignment.R` | Assigned vs. unassigned charge-offs and the do-not-solicit list (runs on sample data) |
| `delinquency_buckets.sql`, `charge_off_assignment.sql` | SQL reference versions of the same logic, with generic table names and parameters |

## Tools Used

R (`dplyr`, `tidyr`, `openxlsx`), SQL, Excel

## Key Insights

[TBD: any pattern you can share qualitatively, e.g. which bucket drew the most attention. No figures unless you want them published.]

## Business Impact

[TBD: how the collections dashboard was used, e.g. targeting promotions or recovery assignment. Add only impact you can stand behind.]

## Skills Demonstrated

SQL, R, KPI definition, portfolio risk reporting, dashboard data preparation, collections operations analytics

## Data

Synthetic only: `data/sample_portfolio_snapshot.csv` and `data/sample_charge_off_accounts.csv`.
