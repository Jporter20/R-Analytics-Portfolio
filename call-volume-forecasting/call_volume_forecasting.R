# Call Volume Forecasting
# Seasonal naive, ETS, and ARIMA forecasts of call-center volume.

rm(list = ls())
gc(reset = TRUE)

library(forecast)
library(ggplot2)

use_sample_data <- TRUE
repo_root <- if (dir.exists("data")) "." else ".."
data_dir <- file.path(repo_root, "data")
output_dir <- file.path(repo_root, "output")
if (!dir.exists(output_dir)) dir.create(output_dir, recursive = TRUE)

if (use_sample_data) {
  volume <- read.csv(file.path(data_dir, "sample_call_volume.csv"), stringsAsFactors = FALSE)
} else {
  stop("Set use_sample_data <- TRUE, or load a private volume series.")
}

volume$month <- as.Date(volume$month)
start_year  <- as.integer(format(min(volume$month), "%Y"))
start_month <- as.integer(format(min(volume$month), "%m"))

Y <- ts(volume$call_volume, start = c(start_year, start_month), frequency = 12)

# ---------------------------------------------------------------------------
# Preliminary analysis
# ---------------------------------------------------------------------------
time_plot <- autoplot(Y) +
  ggtitle("Time Plot: Call Volume Per Month") +
  ylab("Call volume")
ggsave(file.path(output_dir, "volume_time_plot.png"), time_plot, width = 8, height = 5)

DY <- diff(Y)

diff_plot <- autoplot(DY) +
  ggtitle("Time Plot: Change in Call Volume Per Month") +
  ylab("Change in call volume")
ggsave(file.path(output_dir, "volume_diff_plot.png"), diff_plot, width = 8, height = 5)

season_plot <- ggseasonplot(DY) +
  ggtitle("Seasonal Plot: Change in Call Volume Per Month") +
  ylab("Change in call volume")
ggsave(file.path(output_dir, "volume_seasonal_plot.png"), season_plot, width = 8, height = 5)

# ---------------------------------------------------------------------------
# Models
# ---------------------------------------------------------------------------
# Benchmark: seasonal naive on the differenced series
fit_snaive <- snaive(DY)
print(summary(fit_snaive))

# ETS on the original series
fit_ets <- ets(Y)
print(summary(fit_ets))

# ARIMA with regular and seasonal differences
fit_arima <- auto.arima(
  Y,
  d = 1,
  D = 1,
  stepwise = FALSE,
  approximation = FALSE,
  trace = TRUE
)
print(summary(fit_arima))

# ---------------------------------------------------------------------------
# Forecasts (12 months)
# ---------------------------------------------------------------------------
fcst_ets   <- forecast(fit_ets, h = 12)
fcst_arima <- forecast(fit_arima, h = 12)

ets_plot <- autoplot(fcst_ets) + ggtitle("ETS 12-month forecast")
arima_plot <- autoplot(fcst_arima) + ggtitle("ARIMA 12-month forecast")
ggsave(file.path(output_dir, "forecast_ets.png"), ets_plot, width = 8, height = 5)
ggsave(file.path(output_dir, "forecast_arima.png"), arima_plot, width = 8, height = 5)

forecast_tbl <- data.frame(
  month = as.character(time(fcst_arima$mean)),
  ets_point = as.numeric(fcst_ets$mean),
  arima_point = as.numeric(fcst_arima$mean),
  arima_lo_80 = as.numeric(fcst_arima$lower[, 1]),
  arima_hi_80 = as.numeric(fcst_arima$upper[, 1]),
  arima_lo_95 = as.numeric(fcst_arima$lower[, 2]),
  arima_hi_95 = as.numeric(fcst_arima$upper[, 2])
)
write.csv(forecast_tbl, file.path(output_dir, "call_volume_forecast.csv"), row.names = FALSE)
message("Wrote forecast plots and ", file.path(output_dir, "call_volume_forecast.csv"))
