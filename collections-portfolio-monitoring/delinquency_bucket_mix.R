# Delinquency Bucket Mix
# Percent of non-charged-off balance and accounts in each delinquency bucket,
# by snapshot date (supports daily and month-to-date dashboard reporting).

rm(list = ls())
gc(reset = TRUE)

library(dplyr)
library(tidyr)
library(openxlsx)

use_sample_data <- TRUE
repo_root <- if (dir.exists("data")) "." else ".."
data_dir <- file.path(repo_root, "data")
output_dir <- file.path(repo_root, "output")
if (!dir.exists(output_dir)) dir.create(output_dir, recursive = TRUE)

# Bucket codes: 0 = current, 1 = 1-29 DPD, 2 = 30-59, 3 = 60-89, 4 = 90+; "CO" = charged off
bucket_labels <- c(
  "0" = "Current", "1" = "1-29 DPD", "2" = "30-59 DPD", "3" = "60-89 DPD", "4" = "90+ DPD"
)

if (use_sample_data) {
  snapshot <- read.csv(file.path(data_dir, "sample_portfolio_snapshot.csv"), stringsAsFactors = FALSE)
} else {
  stop("Set use_sample_data <- TRUE, or load a private portfolio snapshot extract.")
}

snapshot <- snapshot %>%
  mutate(snapshot_date = as.Date(snapshot_date), status = as.character(status)) %>%
  filter(status != "CO")   # performing portfolio only

# Daily view: balance and account share by bucket
daily_mix <- snapshot %>%
  group_by(snapshot_date) %>%
  mutate(
    pct_of_balance  = round(current_balance / sum(current_balance) * 100, 2),
    pct_of_accounts = round(account_count / sum(account_count) * 100, 2)
  ) %>%
  ungroup() %>%
  mutate(bucket = unname(bucket_labels[status])) %>%
  select(snapshot_date, bucket, current_balance, account_count, pct_of_balance, pct_of_accounts)

# Month-to-date wide view: one row per date, one column per bucket (% of balance)
mtd_wide <- daily_mix %>%
  select(snapshot_date, bucket, pct_of_balance) %>%
  pivot_wider(names_from = bucket, values_from = pct_of_balance)

print(mtd_wide)

wb <- createWorkbook()
addWorksheet(wb, "Daily bucket mix")
addWorksheet(wb, "MTD % of balance")
writeDataTable(wb, 1, daily_mix)
writeDataTable(wb, 2, mtd_wide)
out_file <- file.path(output_dir, "delinquency_bucket_mix.xlsx")
saveWorkbook(wb, out_file, overwrite = TRUE)
message("Wrote ", out_file)
