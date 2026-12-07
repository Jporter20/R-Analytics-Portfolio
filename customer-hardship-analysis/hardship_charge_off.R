# Customer Hardship Analysis
# Flag charge-offs whose recent account notes mention job loss or unemployment.

rm(list = ls())
gc(reset = TRUE)

library(dplyr)
library(lubridate)

use_sample_data <- TRUE
repo_root <- if (dir.exists("data")) "." else ".."
data_dir <- file.path(repo_root, "data")
output_dir <- file.path(repo_root, "output")
if (!dir.exists(output_dir)) dir.create(output_dir, recursive = TRUE)

# Reporting window used as an example; originally parameterized by month
charge_off_start <- as.Date("2019-10-01")
charge_off_end   <- as.Date("2019-10-31")
note_lookback_months <- 3

if (use_sample_data) {
  account_notes <- read.csv(file.path(data_dir, "sample_account_notes.csv"), stringsAsFactors = FALSE)
  charge_offs   <- read.csv(file.path(data_dir, "sample_charge_offs.csv"), stringsAsFactors = FALSE)
} else {
  stop("Set use_sample_data <- TRUE, or load private extracts into account_notes and charge_offs.")
}

account_notes <- account_notes %>%
  mutate(note_date = as.Date(note_date))
charge_offs <- charge_offs %>%
  mutate(
    charge_off_date    = as.Date(charge_off_date),
    charge_off_balance = as.numeric(charge_off_balance)
  )

# Equivalent to the original notes search:
#   note text like '%lost job%' OR '%unemployed%'
#   and note date within the lookback window
note_cutoff <- charge_off_end %m-% months(note_lookback_months)

hardship_notes <- account_notes %>%
  filter(
    grepl("lost job|unemployed", note_text, ignore.case = TRUE),
    note_date > note_cutoff
  ) %>%
  distinct(customer_id, account_seq)

# Original production flow wrote this set to a warehouse table and indexed it.
# In the public version we keep it in memory.

period_charge_offs <- charge_offs %>%
  filter(charge_off_date >= charge_off_start, charge_off_date <= charge_off_end)

summary_tbl <- period_charge_offs %>%
  left_join(hardship_notes %>% mutate(has_hardship_note = TRUE),
            by = c("customer_id", "account_seq")) %>%
  mutate(has_hardship_note = !is.na(has_hardship_note)) %>%
  summarise(
    co_balance_unemployed = sum(charge_off_balance[has_hardship_note], na.rm = TRUE),
    total_co_balance      = sum(charge_off_balance, na.rm = TRUE),
    pct_balance           = co_balance_unemployed / total_co_balance,
    unemployed_accounts   = sum(has_hardship_note),
    total_accounts        = n(),
    pct_accounts          = unemployed_accounts / total_accounts
  )

print(summary_tbl)
write.csv(summary_tbl, file.path(output_dir, "hardship_charge_off_summary.csv"), row.names = FALSE)
message("Wrote ", file.path(output_dir, "hardship_charge_off_summary.csv"))
