# Analyse monthly_clean.csv
library(dplyr)
library(sandwich)  # NeweyWest(): standard errors robust to autocorrelation
library(lmtest)    # coeftest(): coefficient tests with those standard errors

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
  trend = row_number(),
  sunny = format(as.Date(month), "%m") %in% c("04", "05", "06", "07", "08"))  # sunny season: April to August
model <- lm(solar_ratio ~ trend + sunny, data = monthly_data)
print(summary(model))
coef_table <- as.data.frame(summary(model)$coefficients)
write.csv(coef_table, "../data/processed/regression_results.csv")

# Trend per year = 12 x the monthly trend coefficient
cat("Trend per year:", round(12 * coef(model)[["trend"]], 3), "\n")

# Median solar ratio in the sunny season vs other months (boxplot caption)
season_medians <- summarise(group_by(monthly_data, sunny), median_solar_ratio = median(solar_ratio))
print(season_medians)
cat("Median gap (other months - sunny season):",
    round(diff(rev(season_medians$median_solar_ratio)), 3), "\n")

# Robustness check: Newey-West standard errors (monthly residuals may be autocorrelated)
print(coeftest(model, vcov = NeweyWest(model)))
