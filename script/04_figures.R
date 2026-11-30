# Figure 1: solar and wind capture ratios over time
library(ggplot2)

monthly_data <- read.csv("../data/processed/monthly_clean.csv")
monthly_data$month <- as.Date(monthly_data$month)

ggplot(monthly_data, aes(x = month, y = solar_ratio)) +
  geom_line() +
  geom_line(aes(y = wind_ratio) ) +
  geom_hline(yintercept = 1) +
  geom_line(aes(colour = "Solar")) +
  geom_line(aes(y = wind_ratio, colour = "Wind")) +
  labs(title = "Solar and wind capture ratios in Poland, 2021-2026", x = "Month", y = "Capture ratio")

dir.create("../figures", showWarnings = FALSE)
ggsave("../figures/fig1_capture_ratios.png", width = 8, height = 5)
