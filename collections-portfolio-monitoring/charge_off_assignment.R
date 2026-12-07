# Charge-Off Assignment
# Charged-off accounts in a window: assigned vs. unassigned to a recovery agency,
# excluding fraud and bankruptcy, plus unassigned accounts flagged do-not-solicit.

rm(list = ls())
gc(reset = TRUE)

library(dplyr)
library(openxlsx)

use_sample_data <- TRUE
repo_root <- if (dir.exists("data")) "." else ".."
data_dir <- file.path(repo_root, "data")
output_dir <- file.path(repo_root, "output")
if (!dir.exists(output_dir)) dir.create(output_dir, recursive = TRUE)

start_date <- as.Date("2019-06-01")
end_date   <- as.Date("2019-12-31")

if (use_sample_data) {
  accounts <- read.csv(file.path(data_dir, "sample_charge_off_accounts.csv"), stringsAsFactors = FALSE)
} else {
  stop("Set use_sample_data <- TRUE, or load a private charge-off extract.")
}

co <- accounts %>%
  mutate(charge_off_date = as.Date(charge_off_date), agency = trimws(agency)) %>%
  filter(
    charge_off_date >= start_date, charge_off_date <= end_date,
    charge_off_flag == "Y",
    is_bankruptcy == "N",
    !grepl("^FRAUD", general_line)
  ) %>%
  mutate(assigned = agency != "")

counts <- co %>%
  summarise(
    total_assigned_accounts   = sum(assigned),
    total_unassigned_accounts = sum(!assigned),
    pct_assigned              = round(total_assigned_accounts / n() * 100, 1)
  )

account_summary <- co %>%
  distinct(loan_num, charge_off_date, agency) %>%
  arrange(charge_off_date)

unassigned_dns <- co %>%
  filter(!assigned, do_not_solicit == "Y") %>%
  distinct(customer_id, loan_num, charge_off_date, do_not_solicit, agency) %>%
  arrange(charge_off_date)

print(counts)

wb <- createWorkbook()
addWorksheet(wb, "Assignment counts"); writeData(wb, 1, counts)
addWorksheet(wb, "Account summary");   writeDataTable(wb, 2, account_summary)
addWorksheet(wb, "Unassigned DNS");    writeDataTable(wb, 3, unassigned_dns)
out_file <- file.path(output_dir, "charge_off_assignment.xlsx")
saveWorkbook(wb, out_file, overwrite = TRUE)
message("Wrote ", out_file)
