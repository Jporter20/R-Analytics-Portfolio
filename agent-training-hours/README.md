# Agent Training Hours

## Business Problem

Operations needed a monthly view of training and meeting time, and of how many agents were being trained, by department and by call-center site, to understand where staff time was going.

## Objective

Summarize training hours, meeting hours, and distinct agent counts by month, department, and site.

## Approach

- Start from agent-level summary minutes for training and meetings.
- Map raw department codes into reporting groups (customer service, collections, merchant care, vendor, new hires).
- Split by site (generalized here to `site_a` and `site_b`).
- Aggregate hours (minutes ÷ 60) and distinct agents by month and department.

## Dashboard / reporting supported

[TBD: confirm — did this feed a QA or workforce dashboard?]

## Tools Used

R (`dplyr`), SQL (the original was SQL; this is an R version of the same logic)

## Key Insights

[TBD: qualitative comparison between sites or departments, if you want one.]

## Business Impact

[TBD]

## Skills Demonstrated

SQL, R, workforce reporting, data grouping and mapping

## Data

Synthetic: `data/sample_agent_summary.csv`. Run `agent_training_hours.R`.
