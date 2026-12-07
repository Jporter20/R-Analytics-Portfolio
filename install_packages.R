# Packages used across the projects (R >= 4.1, dplyr >= 1.1)
pkgs <- c("dplyr", "tidyr", "lubridate", "openxlsx", "ggplot2", "forecast",
          "tseries", "tm", "SnowballC", "wordcloud", "RColorBrewer")
install.packages(setdiff(pkgs, rownames(installed.packages())))
