# Read TGE monthly price indices (row 1 of the sheet is empty)
library(readxl)
library(dplyr)

indices <- read_excel("../data/raw/tge_monthly_indices.xlsx", skip = 1)
print(tail(indices))
monthly_data<- filter(indices, stringr::str_detect(month, "^[0-9]+$"))
monthly_data <- mutate(monthly_data, month = as.Date(as.numeric(month), origin = "1899-12-30"))
monthly_data <- mutate(monthly_data, solar_ratio = TGePVm / TGeBASEm, wind_ratio  = TGeONSHOREm / TGeBASEm)
print(tail(monthly_data))

