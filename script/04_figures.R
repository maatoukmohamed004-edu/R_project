# Figures: capture ratios over time, summer boxplot, seasonal profile by year
library(ggplot2)
theme_set(theme_minimal(base_size = 18) + theme(legend.position = "bottom"))

monthly_data <- read.csv("../data/processed/monthly_clean.csv")
monthly_data$month <- as.Date(monthly_data$month)
dir.create("../figures", showWarnings = FALSE)

# Figure 1: solar vs wind over time
ggplot(monthly_data, aes(x = month)) +
  geom_line(aes(y = solar_ratio, colour = "Solar")) +
  geom_line(aes(y = wind_ratio, colour = "Wind")) +
  geom_hline(yintercept = 1, linetype = "dashed") +
  labs(title = "Solar and wind capture ratios in Poland, 2021-2026",
       x = "Month", y = "Capture ratio", colour = "")
ggsave("../figures/fig1_capture_ratios.png", width = 8, height = 5)

# Figure 2: summer vs other months
monthly_data$summer <- format(monthly_data$month, "%m") %in% c("06", "07", "08")
ggplot(monthly_data, aes(x = summer, y = solar_ratio)) +
  geom_boxplot() +
  scale_x_discrete(labels = c("Other months", "Summer")) +
  labs(title = "Solar capture ratio: summer vs other months",
       x = NULL, y = "Solar capture ratio")
ggsave("../figures/fig2_summer_boxplot.png", width = 6, height = 5)

# Figure 3: one line per year
monthly_data$year <- format(monthly_data$month, "%Y")
monthly_data$month_num <- as.numeric(format(monthly_data$month, "%m"))
ggplot(monthly_data, aes(x = month_num, y = solar_ratio, group = year, colour = year)) +
  geom_line() +
  geom_hline(yintercept = 1, linetype = "dashed") +
  scale_x_continuous(breaks = 1:12) +
  labs(title = "Solar capture ratio by month of the year",
       x = "Month of the year", y = "Solar capture ratio", colour = "Year")
ggsave("../figures/fig3_solar_by_year.png", width = 8, height = 5)
