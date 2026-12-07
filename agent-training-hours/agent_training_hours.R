# Agent Training Hours
# Monthly training and meeting hours by department and site.

rm(list = ls())
gc(reset = TRUE)

library(dplyr)
library(lubridate)

use_sample_data <- TRUE
repo_root <- if (dir.exists("data")) "." else ".."
data_dir <- file.path(repo_root, "data")
output_dir <- file.path(repo_root, "output")
if (!dir.exists(output_dir)) dir.create(output_dir, recursive = TRUE)

if (use_sample_data) {
  agent_summary <- read.csv(file.path(data_dir, "sample_agent_summary.csv"), stringsAsFactors = FALSE)
} else {
  stop("Set use_sample_data <- TRUE, or load a private agent-summary extract.")
}

agent_summary <- agent_summary %>%
  mutate(summary_date = as.Date(summary_date))

# Collapse source department labels into reporting groups
map_dept <- function(dept) {
  # Order matters: more specific patterns first
  dplyr::case_when(
    is.na(dept) ~ "New Hires",
    grepl("^Collections|^DP", dept, ignore.case = TRUE) ~ "Collections",
    grepl("^MC|^Funding|^Merchant", dept, ignore.case = TRUE) ~ "Merchant Care",
    grepl("^Vendor", dept, ignore.case = TRUE) ~ "Vendor",
    grepl("^C|^SR|^TEC|^Welcome Call", dept, ignore.case = TRUE) ~ "CS",
    TRUE ~ "Other"
  )
}

training <- agent_summary %>%
  filter(training_min > 0) %>%
  mutate(
    month     = format(summary_date, "%Y-%m"),
    dept_name = map_dept(dept)
  ) %>%
  group_by(month, site, dept_name) %>%
  summarise(
    training_hours = round(sum(training_min, na.rm = TRUE) / 60, 2),
    meeting_hours  = round(sum(meeting_min, na.rm = TRUE) / 60, 2),
    total_agents   = n_distinct(agent_id),
    .groups = "drop"
  ) %>%
  arrange(month, site, dept_name)

print(training)
write.csv(training, file.path(output_dir, "agent_training_hours.csv"), row.names = FALSE)
message("Wrote ", file.path(output_dir, "agent_training_hours.csv"))
