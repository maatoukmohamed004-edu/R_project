# Clean TGE monthly indices and add capture ratios
library(readxl)    
library(dplyr)     
library(stringr)   

indices <- read_excel("../data/raw/tge_monthly_indices.xlsx", skip = 1)
monthly_data <- filter(indices, str_detect(month, "^[0-9]+$"))
monthly_data <- mutate(monthly_data, month = as.Date(as.numeric(month), origin = "1899-12-30"))
monthly_data <- filter(monthly_data, month <= as.Date("2026-10-01"))  # keep Jan 2021 to Oct 2026 (70 months), as on the poster
monthly_data <- mutate(monthly_data, solar_ratio = TGePVm / TGeBASEm, wind_ratio  = TGeONSHOREm / TGeBASEm)
dir.create("../data/processed", showWarnings = FALSE)
write.csv(monthly_data, "../data/processed/monthly_clean.csv", row.names = FALSE)
print(tail(monthly_data))
