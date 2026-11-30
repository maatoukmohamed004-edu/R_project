# Analyse monthly_clean.csv
library(dplyr)

monthly_data <- read.csv ("../data/processed/monthly_clean.csv")
stats_table <- summarise(monthly_data,
  solar_mean   = mean(solar_ratio),            wind_mean   = mean(wind_ratio),
  solar_median = median(solar_ratio),          wind_median = median(wind_ratio),
  solar_sd     = sd(solar_ratio),              wind_sd     = sd(wind_ratio),
  solar_q1     = quantile(solar_ratio, 0.25),  wind_q1     = quantile(wind_ratio, 0.25),
  solar_q3     = quantile(solar_ratio, 0.75),  wind_q3     = quantile(wind_ratio, 0.75),
  solar_min    = min(solar_ratio),             wind_min    = min(wind_ratio),
  solar_max    = max(solar_ratio),             wind_max    = max(wind_ratio))
print(stats_table)
write.csv(stats_table, "../data/processed/descriptive_stats.csv", row.names = FALSE)

monthly_data <- arrange(monthly_data, month)
monthly_data <- mutate(monthly_data,
  trend  = row_number(),
  summer = format(as.Date(month), "%m") %in% c("06", "07", "08"))
model <- lm(solar_ratio ~ trend + summer, data = monthly_data)
print(summary(model))
coef_table <- as.data.frame(summary(model)$coefficients)
write.csv(coef_table, "../data/processed/regression_results.csv")
