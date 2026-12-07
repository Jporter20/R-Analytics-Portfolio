# Account Lookup Automation
# Intake a list of loan numbers and return selected account fields for review.

rm(list = ls())
gc(reset = TRUE)

library(dplyr)
library(openxlsx)

use_sample_data <- TRUE
repo_root <- if (dir.exists("data")) "." else ".."
data_dir <- file.path(repo_root, "data")
output_dir <- file.path(repo_root, "output")
if (!dir.exists(output_dir)) dir.create(output_dir, recursive = TRUE)

if (use_sample_data) {
  file_in <- read.csv(file.path(data_dir, "sample_account_lookup_input.csv"), stringsAsFactors = FALSE)
  loan_accounts <- read.csv(file.path(data_dir, "sample_loan_accounts.csv"), stringsAsFactors = FALSE)
} else {
  stop("Set use_sample_data <- TRUE, or point file_in at a private intake file.")
}

file_in <- file_in %>%
  mutate(loan_num = trimws(as.character(loan_num)))

# Original SQL (sanitized):
# SELECT loan_num, charge_off_date, last_payment_date, last_payment_amt
# FROM loan_accounts
# WHERE loan_num IN (...)

lookup_out <- loan_accounts %>%
  mutate(loan_num = trimws(as.character(loan_num))) %>%
  filter(loan_num %in% file_in$loan_num) %>%
  select(loan_num, charge_off_date, last_payment_date, last_payment_amt)

out_file <- file.path(output_dir, "account_lookup_results.xlsx")
write.xlsx(lookup_out, out_file)
message("Wrote ", out_file, " (", nrow(lookup_out), " rows)")
