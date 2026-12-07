# Merchant Complaints Summary
# Scorecard of recent merchant-related complaints vs. each merchant's open accounts.

rm(list = ls())
gc(reset = TRUE)

library(dplyr)
library(lubridate)

use_sample_data <- TRUE
repo_root <- if (dir.exists("data")) "." else ".."
data_dir <- file.path(repo_root, "data")
output_dir <- file.path(repo_root, "output")
if (!dir.exists(output_dir)) dir.create(output_dir, recursive = TRUE)

# Example "as of" date for the synthetic data; production runs used the current date
as_of_date <- as.Date("2019-11-30")
lookback_days <- 90
merchant_categories <- c("Vendor/Dealer Experience", "No Merchandise")

if (use_sample_data) {
  complaints <- read.csv(file.path(data_dir, "sample_merchant_complaints.csv"), stringsAsFactors = FALSE)
  open_accounts <- read.csv(file.path(data_dir, "sample_merchant_open_accounts.csv"), stringsAsFactors = FALSE)
} else {
  stop("Set use_sample_data <- TRUE, or load private extracts into complaints and open_accounts.")
}

complaints <- complaints %>%
  mutate(
    received_date   = as.Date(received_date),
    days_to_resolve = suppressWarnings(as.numeric(days_to_resolve))
  ) %>%
  filter(
    received_date >= as_of_date - lookback_days,
    category_value %in% merchant_categories
  )

# Average days to resolve uses closed complaints only
avg_time_to_close <- complaints %>%
  filter(!is.na(days_to_resolve)) %>%
  group_by(merchant_name, merchant_id, loan_type) %>%
  summarise(avg_days_to_resolve = mean(days_to_resolve), .groups = "drop")

merchant_summary <- complaints %>%
  group_by(merchant_name, merchant_id, loan_type) %>%
  summarise(
    complaints = n(),
    num_closed = sum(is_closed == 1),
    pct_closed = num_closed / n(),
    .groups = "drop"
  ) %>%
  left_join(avg_time_to_close, by = c("merchant_name", "merchant_id", "loan_type")) %>%
  left_join(open_accounts %>% select(merchant_id, open_accounts), by = "merchant_id") %>%
  filter(!is.na(open_accounts)) %>%
  mutate(complaints_pct_open_accounts = complaints / open_accounts) %>%
  arrange(desc(complaints_pct_open_accounts))

scorecard <- merchant_summary %>%
  mutate(
    pct_closed = paste0(round(pct_closed * 100, 2), "%"),
    complaints_as_pct_of_prior_month_end_open_accounts =
      paste0(round(complaints_pct_open_accounts * 100, 2), "%"),
    avg_days_to_resolve = round(avg_days_to_resolve, 2)
  ) %>%
  select(
    merchant_name, merchant_id, loan_type, complaints, open_accounts,
    complaints_as_pct_of_prior_month_end_open_accounts,
    num_closed, pct_closed, avg_days_to_resolve
  )

print(scorecard)
write.csv(scorecard, file.path(output_dir, "merchant_complaint_scorecard.csv"), row.names = FALSE)
message("Wrote ", file.path(output_dir, "merchant_complaint_scorecard.csv"))
