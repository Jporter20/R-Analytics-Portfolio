# Call Volume Forecasting

## Business Problem

The call center needed expected call volume to plan staffing. Volume had a clear trend and seasonality, so a simple average would not do.

## Objective

Forecast monthly call volume for the next 12 months, compare a simple benchmark against ETS and ARIMA, and deliver the forecast and charts.

## Approach

- Load historical monthly volume and convert it to a time series.
- Review the time plot, the first-differenced series, and the seasonal plot.
- Fit a seasonal-naive benchmark, an ETS model, and an ARIMA model with regular and seasonal differencing.
- Forecast 12 months with ETS and ARIMA, save plots, and export the forecast table.

**Spreading a forecast across days in Excel.** The weekly forecast was allocated to days with a `SUMIF`-based share (`docs/excel-sumif-forecast-allocation.png`):

```
=H3/SUMIF(I$2:I$262,I3,H$2:H$262)
```

Each day's value is divided by the total for the same week key, so the daily shares add up to the weekly total.

## Dashboard / reporting supported

[TBD: confirm — staffing plan, call-center dashboard, or other?]

## Tools Used

R (`forecast`, `ggplot2`), Excel

## Key Insights

[TBD: which model you relied on and what the seasonal pattern meant for staffing. The sample series is synthetic.]

## Business Impact

[TBD]

## Skills Demonstrated

Time-series forecasting, model comparison, data visualization, stakeholder reporting

## Data

Synthetic: `data/sample_call_volume.csv`. Run `call_volume_forecasting.R`.
