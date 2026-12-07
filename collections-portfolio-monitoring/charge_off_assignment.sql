-- Charge-off assignment reporting
-- Lists charged-off accounts in a date window, with agency assignment.
-- Fraud-related accounts are excluded. Internal table and field names have been generalized.

-- Assigned vs. unassigned counts in the window
SELECT
    SUM(CASE WHEN agency IS NOT NULL AND agency <> '' THEN 1 ELSE 0 END) AS total_assigned_accounts,
    SUM(CASE WHEN agency IS NULL OR agency = '' THEN 1 ELSE 0 END) AS total_unassigned_accounts
FROM loan_accounts
WHERE charge_off_date BETWEEN :start_date AND :end_date
  AND charge_off_flag = 'Y'
  AND is_bankruptcy = 'N'
  AND COALESCE(general_line, '') NOT LIKE 'FRAUD%';

-- Account-level summary for the workbook
SELECT DISTINCT
    loan_num,
    charge_off_date,
    agency
FROM loan_accounts
WHERE charge_off_date BETWEEN :start_date AND :end_date
  AND charge_off_flag = 'Y'
  AND is_bankruptcy = 'N'
  AND COALESCE(general_line, '') NOT LIKE 'FRAUD%'
ORDER BY charge_off_date;

-- Unassigned charge-offs that also have a do-not-solicit flag
SELECT DISTINCT
    customer_id,
    loan_num,
    charge_off_date,
    do_not_solicit,
    agency
FROM loan_accounts
WHERE charge_off_date BETWEEN :start_date AND :end_date
  AND charge_off_flag = 'Y'
  AND is_bankruptcy = 'N'
  AND COALESCE(general_line, '') NOT LIKE 'FRAUD%'
  AND do_not_solicit = 'Y'
  AND (agency IS NULL OR agency = '')
ORDER BY charge_off_date;
