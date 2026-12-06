# 02_clean.R: clean TGE monthly indices and add the capture ratios
# Reads data/raw/tge_monthly_indices.xlsx, writes data/processed/monthly_clean.csv. Run from the script/ folder.

# Why: read_excel() reads .xlsx files directly, so no manual conversion to CSV.
library(readxl)
# Why: filter() keeps rows and mutate() adds columns, in a way that is easy to read.
library(dplyr)
# Why: str_detect() tests text against a pattern; we use it to find the real data rows.
library(stringr)

# Why: reads the first sheet ("indices"); row 1 is empty, so skip = 1 starts at the column names (read_excel would also skip it on its own).
indices <- read_excel("../data/raw/tge_monthly_indices.xlsx", skip = 1)
# Why: real months are written as digits only (Excel dates such as 46296), so this drops the empty row and the footnote at the bottom.
monthly_data <- filter(indices, str_detect(month, "^[0-9]+$"))
# Why: the footnote made R read "month" as text, so as.numeric() first; Excel counts days from 30 Dec 1899, so 46296 becomes 2026-10-01.
monthly_data <- mutate(monthly_data, month = as.Date(as.numeric(month), origin = "1899-12-30"))
# Why: fix the sample to Jan 2021 - Oct 2026 (70 months), so results match the poster even after TGE adds new months.
monthly_data <- filter(monthly_data, month <= as.Date("2026-10-01"))
# Why: capture ratio = price earned by solar (or wind) / average market price; 1 = average price, below 1 = less.
monthly_data <- mutate(monthly_data, solar_ratio = TGePVm / TGeBASEm, wind_ratio  = TGeONSHOREm / TGeBASEm)
# Why: check that no value is missing; an NA would make mean() return NA and lm() silently drop that month.
print(colSums(is.na(monthly_data)))
# Why: write.csv() fails if the folder does not exist; showWarnings = FALSE stays quiet if it already exists.
dir.create("../data/processed", showWarnings = FALSE)
# Why: save the clean table so scripts 03 and 04 start from the same data; row.names = FALSE avoids an extra column of row numbers.
write.csv(monthly_data, "../data/processed/monthly_clean.csv", row.names = FALSE)
# Why: look at the last 6 months to check that the dates and ratios look sensible.
print(tail(monthly_data))
