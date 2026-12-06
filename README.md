# Is solar power losing value in Poland?

First-year R project (Logiciels statistiques I, ESSAI Tunis, 2026).

## Research question

Has the **solar capture ratio** in Poland fallen over 2021–2026, and is it lower in the sunny season (April to August)?

The capture ratio compares what solar power earns with the average market price of the same month:

    capture ratio = TGePVm / TGeBASEm

- A ratio of 1 means solar earns the average price.
- A ratio below 1 means solar earns less than the average price.

## Data source

- **Who:** TGE, the Polish Power Exchange (Towarowa Giełda Energii).
- **What:** the "monthly indices" Excel file, published at <https://tge.pl/Statistic-data>.
- **Columns used:**
  - `TGeBASEm`: plain average of the 24 hourly Day-Ahead prices (the market price).
  - `TGePVm`: the same hourly prices, weighted by a standard solar production profile (what solar earns).
  - `TGeONSHOREm`: the same for onshore wind (used only as a reference).
- **Period:** January 2021 to October 2026, so 70 months.
- The file I used is saved in `data/raw/tge_monthly_indices.xlsx`, so you can reproduce my results without downloading anything.

## Results

On average, solar earns only about 87% of the average market price (mean capture ratio 0.87). A linear regression shows that the capture ratio falls by about 0.07 per year over 2021–2026 and is about 0.20 lower from April to August, the sunniest months (both p < 0.001).

## How to run

You need R 4.6.2, the version recorded in `renv.lock`.

1. **Install the exact package versions** (only once). Open R in the project folder and run:

   ```r
   renv::restore()
   ```

   `renv` reads `renv.lock` and installs the same package versions that I used.

2. **Run the four scripts in order, from inside the `script/` folder.** The scripts use paths such as `../data/raw/`, so they only work from that folder.

   ```sh
   cd script
   Rscript 01_download.R   # optional, see below
   Rscript 02_clean.R
   Rscript 03_analysis.R
   Rscript 04_figures.R
   ```

   In RStudio, first set the working directory to `script/` (Session → Set Working Directory → Choose Directory).

   In any other editor, just open R inside the `script/` folder and run the scripts in order, for example with `source("01_download.R")`, then `source("02_clean.R")`, and so on.

`01_download.R` is optional: it replaces the saved Excel file with TGE's latest version. `02_clean.R` keeps only the months up to October 2026, so the results stay the same as on the poster.

To rebuild the poster, run `04_figures.R` first (the poster uses the PNG files in `figures/`), then compile `poster/poster.tex` with LaTeX.

## What each script creates

| Script | Reads | Creates |
|---|---|---|
| `01_download.R` | the TGE website | `data/raw/tge_monthly_indices.xlsx` |
| `02_clean.R` | `data/raw/tge_monthly_indices.xlsx` | `data/processed/monthly_clean.csv`: one row per month, with `solar_ratio` and `wind_ratio` |
| `03_analysis.R` | `data/processed/monthly_clean.csv` | `data/processed/descriptive_stats.csv` and `data/processed/regression_results.csv`; it also prints the trend per year, the seasonal medians and the Newey-West check |
| `04_figures.R` | `data/processed/monthly_clean.csv` | `figures/fig1_capture_ratios.png`, `figures/fig2_summer_boxplot.png` and `figures/fig3_solar_by_year.png` |

The folders `data/processed/` and `figures/` are created by the scripts; they are not stored on GitHub.
