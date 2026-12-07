# Agent Training Hours

## Business Problem

There was no visibility into training hours. Operations needed a view of training and meeting time, and of how many agents were being trained, by department and by call-center site, so leaders could stay on top of training.

## Objective

Automate a recurring Excel report for senior managers that summarizes training hours, meeting hours, and distinct agent counts by month, department, and site.

## Approach

- Start from agent-level summary minutes for training and meetings.
- Map raw department codes into reporting groups (customer service, collections, merchant care, vendor, new hires).
- Split by site (generalized here to `site_a` and `site_b`).
- Aggregate hours (minutes ÷ 60) and distinct agents by month and department.
- Export an Excel report that was sent to senior managers. This process was automated in R and ran on a recurring basis (likely monthly, though the exact cadence is not confirmed).

## Dashboard / reporting supported

An automated, recurring Excel report for senior managers, produced during the COVID period.

## Tools Used

R (`dplyr`), SQL (the original was SQL; this is an R version of the same logic), Excel

## Key Insights

Original findings are not published here. The sample output in this repository is synthetic and is included only to demonstrate the workflow.

## Business Impact

This work created visibility into training hours that had not been available before. An automated Excel report was sent to senior managers during the COVID period so they could stay on top of training.

## Skills Demonstrated

SQL, R, workforce reporting, data grouping and mapping, report automation

## Data

Synthetic: `data/sample_agent_summary.csv`. Run `agent_training_hours.R`.
