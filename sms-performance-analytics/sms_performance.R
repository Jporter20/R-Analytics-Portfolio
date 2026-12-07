# SMS Performance Analytics
# Build day-level and hour-level inbound volume, response rates, and response times.
# Default: synthetic sample data. No production logs, inbox numbers, or credentials.

rm(list = ls())
gc(reset = TRUE)

library(dplyr)
library(lubridate)
library(openxlsx)

use_sample_data <- TRUE

# Relative to the repository root
repo_root <- if (dir.exists("data")) "." else ".."
data_dir <- file.path(repo_root, "data")
output_dir <- file.path(repo_root, "output")
if (!dir.exists(output_dir)) dir.create(output_dir, recursive = TRUE)

# Placeholder for the inbound inbox / short code used in production
sms_inbox_number <- "00000"

if (use_sample_data) {
  sms_log <- read.csv(file.path(data_dir, "sample_sms_log.csv"), stringsAsFactors = FALSE)
} else {
  # Optional private use only: connect with environment variables, never hard-coded secrets.
  # sms_log <- DBI::dbGetQuery(con, "...inbound/outbound SMS from sms_log...")
  stop("Set use_sample_data <- TRUE, or load a private SMS extract into sms_log.")
}

sms_log <- sms_log %>%
  mutate(
    sent_date = as.Date(sent_date),
    sent_dt   = as.POSIXct(paste(sent_date, sent_time), tz = "UTC")
  )

# Keep business hours (8:00–19:00), consistent with the original reporting window
sms_log <- sms_log %>%
  filter(hour(sent_dt) >= 8, hour(sent_dt) <= 19)

# Exclude automated / marketing-style traffic (generic tokens, not brand or phone numbers)
automated_pattern <- "brand_name|short_link|sorry we are closed|support_phone"
sms_log <- sms_log %>%
  filter(!grepl(automated_pattern, message_text, ignore.case = TRUE))

inbound <- sms_log %>%
  filter(direction == "inbound" | destination_number == sms_inbox_number)

outbound <- sms_log %>%
  filter(direction == "outbound" | source_number == sms_inbox_number)

# Match an inbound message to a same-day outbound reply to that customer
paired <- inbound %>%
  left_join(
    outbound %>%
      select(
        customer_number = destination_number,
        outbound_date   = sent_date,
        outbound_dt     = sent_dt,
        outbound_message = message_text
      ),
    by = c("source_number" = "customer_number", "sent_date" = "outbound_date"),
    relationship = "many-to-many"
  ) %>%
  group_by(source_number, sent_date, sent_dt, message_text, loan_num) %>%
  # If several replies exist that day, use the first one after the inbound when possible
  arrange(outbound_dt, .by_group = TRUE) %>%
  slice(1) %>%
  ungroup() %>%
  mutate(
    response_seconds = as.numeric(difftime(outbound_dt, sent_dt, units = "secs")),
    responded        = !is.na(outbound_dt)
  )

sms_by_day <- paired %>%
  group_by(sent_date) %>%
  summarise(
    total_inbound_volume = n(),
    total_responded_to   = sum(responded),
    avg_response_time    = mean(abs(response_seconds), na.rm = TRUE),
    .groups = "drop"
  ) %>%
  mutate(response_rate = total_responded_to / total_inbound_volume)

sms_by_hour <- paired %>%
  mutate(hour = hour(sent_dt)) %>%
  group_by(sent_date, hour) %>%
  summarise(
    total_inbound_volume = n(),
    total_responded_to   = sum(responded),
    avg_response_time    = mean(abs(response_seconds), na.rm = TRUE),
    .groups = "drop"
  )

sms_details <- paired %>%
  transmute(
    customer_number = source_number,
    loan_num,
    inbound_date_time  = sent_dt,
    outbound_date_time = outbound_dt,
    difference_seconds = abs(response_seconds),
    inbound_message    = message_text,
    outbound_message
  )

header_style <- createStyle(
  textDecoration = "BOLD",
  fontColour = "#FFFFFF",
  fontSize = 12,
  fontName = "Arial Narrow",
  fgFill = "#4F80BD"
)

wb <- createWorkbook()
addWorksheet(wb, "MTD SMS transactions")
addWorksheet(wb, "Hourly SMS transactions")
addWorksheet(wb, "SMS transactions Details")
writeDataTable(wb, 1, sms_by_day, headerStyle = header_style)
writeDataTable(wb, 2, sms_by_hour, headerStyle = header_style)
writeDataTable(wb, 3, sms_details, headerStyle = header_style)
setColWidths(wb, 1, cols = 1:ncol(sms_by_day), widths = "auto")
setColWidths(wb, 2, cols = 1:ncol(sms_by_hour), widths = "auto")
setColWidths(wb, 3, cols = 1:ncol(sms_details), widths = "auto")

out_file <- file.path(output_dir, paste0("sms_transactions_", Sys.Date(), ".xlsx"))
saveWorkbook(wb, out_file, overwrite = TRUE)
message("Wrote ", out_file)

# Original workflow emailed this workbook to operations stakeholders.
# Recipients are not stored in this public project.
