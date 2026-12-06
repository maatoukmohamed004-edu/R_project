# Figures: capture ratios over time, sunny-season boxplot, seasonal profile by year
library(ggplot2)
library(tidyr)  # pivot_longer(): stack the solar and wind columns into one column for Figure 1
theme_set(theme_minimal(base_size = 18) + theme(legend.position = "bottom"))

monthly_data <- read.csv("../data/processed/monthly_clean.csv")
monthly_data$month <- as.Date(monthly_data$month)
dir.create("../figures", showWarnings = FALSE)

# Figure 1: solar vs wind over time
# Tidy (long) table: one row per month and source (140 rows), so one geom_line() draws both lines
long_data <- pivot_longer(monthly_data, cols = c(solar_ratio, wind_ratio), names_to = "source", values_to = "ratio")
long_data$source <- ifelse(long_data$source == "solar_ratio", "Solar", "Wind")
ggplot(long_data, aes(x = month, y = ratio, colour = source)) +
  geom_line() +
  geom_hline(yintercept = 1, linetype = "dashed") +
  labs(x = "Year", y = "Capture ratio", colour = "")
ggsave("../figures/fig1_capture_ratios.png", width = 7, height = 4.5)

# Figure 3 on the poster (file fig2): sunny season (April to August) vs other months
monthly_data$sunny <- format(monthly_data$month, "%m") %in% c("04", "05", "06", "07", "08")
ggplot(monthly_data, aes(x = sunny, y = solar_ratio)) +
  geom_boxplot() +
  scale_x_discrete(labels = c("Other months", "Sunny season\n(Apr-Aug)")) +
  labs(x = NULL, y = "Solar capture ratio")
ggsave("../figures/fig2_summer_boxplot.png", width = 5, height = 4.5)

# Figure 2 on the poster (file fig3): one line per year
monthly_data$year <- format(monthly_data$month, "%Y")
monthly_data$month_num <- as.numeric(format(monthly_data$month, "%m"))
ggplot(monthly_data, aes(x = month_num, y = solar_ratio, group = year, colour = year)) +
  geom_line() +
  geom_hline(yintercept = 1, linetype = "dashed") +
  scale_x_continuous(breaks = 1:12) +
  scale_colour_viridis_d(end = 0.85, direction = -1) +  # first year light green, last year dark purple (no pale yellow)
  labs(x = "Month of the year", y = "Solar capture ratio", colour = "Year")
ggsave("../figures/fig3_solar_by_year.png", width = 7, height = 4.5)
