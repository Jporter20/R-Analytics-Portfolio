# SMS Performance Analytics

## Business Problem

Leadership did not have a clear view of how inbound customer text messages were being handled. They needed to know how many messages arrived, how many received a same-day reply, and how long replies took, by day and by hour.

## Objective

Measure inbound SMS volume, response rate, and average response time so operations could spot peak hours and coach toward faster responses.

## Approach

- Take inbound and outbound SMS activity for the month through the prior day, within business hours (8:00–19:00).
- Exclude automated and marketing-style messages (generic tokens in the sample: brand text, short links, after-hours notices, support-number blasts).
- Match each inbound message to the first same-day outbound reply to that customer.
- Calculate volume, number responded to, and average response time by day and by hour, plus a message-level detail tab.
- Export a three-tab Excel workbook.

## Dashboard / reporting supported

The script exports a three-tab Excel workbook covering month-to-date volume, hourly trends, and message-level detail.

## Tools Used

R (`dplyr`, `lubridate`, `openxlsx`; requires dplyr ≥ 1.1), SQL, Excel

## Key Insights

Original findings are not published here. The sample output in this repository is synthetic and is included only to demonstrate the workflow.

## Business Impact

The script produces an Excel workbook of inbound volume, response rates, and response times by day and by hour.

## Skills Demonstrated

SQL, R, KPI reporting, operational analytics, Excel automation

## Data

Synthetic: `data/sample_sms_log.csv`. Run `sms_performance.R`.
