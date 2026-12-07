-- Delinquency bucket mix
-- Production table names have been replaced with generic ones.
-- status 0 = current, 1 = 1-29 days, 2 = 30-59, 3 = 60-89, 4 = 90+; "CO" = charged off. SQL reference only; parameters are written as :name.

-- Daily mix by bucket, as a percent of non-charged-off balance
SELECT
    snapshot_date,
    status,
    ROUND(SUM(current_balance), 2) AS current_balance_total,
    ROUND(SUM(current_balance), 2) / (
        SELECT ROUND(SUM(current_balance), 2)
        FROM portfolio_snapshot
        WHERE snapshot_date = :report_date
          AND status <> 'CO'
    ) * 100 AS percentage
FROM portfolio_snapshot
WHERE snapshot_date = :report_date
  AND status <> 'CO'
GROUP BY snapshot_date, status;

-- Month-to-date: percent of balance in each bucket, one row per snapshot date
SELECT
    snapshot_date,
    ROUND(SUM(current_balance), 2) AS current_balance_total,
    SUM(CASE WHEN status = 0 THEN current_balance ELSE 0 END) / SUM(current_balance) * 100 AS status_0_balance,
    SUM(CASE WHEN status = 1 THEN current_balance ELSE 0 END) / SUM(current_balance) * 100 AS status_1_balance,
    SUM(CASE WHEN status = 2 THEN current_balance ELSE 0 END) / SUM(current_balance) * 100 AS status_2_balance,
    SUM(CASE WHEN status = 3 THEN current_balance ELSE 0 END) / SUM(current_balance) * 100 AS status_3_balance,
    SUM(CASE WHEN status = 4 THEN current_balance ELSE 0 END) / SUM(current_balance) * 100 AS status_4_balance
FROM portfolio_snapshot
WHERE snapshot_date >= DATE_FORMAT(CURDATE(), '%Y-%m-01')
  AND status <> 'CO'
GROUP BY snapshot_date;
