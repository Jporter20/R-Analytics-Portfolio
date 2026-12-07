# Origination Date Enrichment
# Fill missing account-open dates using origination funded dates.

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
  file_in <- read.csv(file.path(data_dir, "sample_loans_missing_open_date.csv"), stringsAsFactors = FALSE)
  originations <- read.csv(file.path(data_dir, "sample_originations.csv"), stringsAsFactors = FALSE)
} else {
  stop("Set use_sample_data <- TRUE, or point file_in at a private intake file.")
}

file_in <- file_in %>%
  mutate(loan_num = trimws(as.character(loan_num)))

funded_date <- originations %>%
  mutate(loan_num = trimws(as.character(loan_num))) %>%
  select(loan_num, funded_date)

file_out <- file_in %>%
  left_join(funded_date, by = "loan_num") %>%
  mutate(account_open_date = funded_date) %>%
  select(-funded_date)

out_file <- file.path(output_dir, "loans_with_open_date.xlsx")
write.xlsx(file_out, out_file)
message("Wrote ", out_file)
