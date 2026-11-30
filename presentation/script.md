# Oral presentation: "Is solar power losing value in Poland?"

About 3 minutes. Text in [brackets] is an action, not something to say.
The three numbers in bold are the ones to remember.

---

## Full script (about 3 minutes)

### 1. Hook and research question (about 25 s)

[Stand next to the left column. Point at the title.]

Good morning. Imagine you own solar panels in Poland. On sunny days, thousands of other panels produce at the same hours, so the price goes down exactly when you sell. This is called cannibalisation.

[Point at "Research question".]

My question is: has the value of solar power fallen in Poland over 2021 to 2026, and is it lower in the sunny season?

### 2. Data and capture ratio (about 25 s)

[Point at "1- Data and cleaning".]

I used monthly prices from the Polish Power Exchange, called TGE: 70 months, from January 2021 to October 2026. My R scripts download and clean their file.

[Point at the formula CR = P_PV / P_BASE.]

My measure is the capture ratio: the price solar earns, divided by the average market price. A ratio of 1 means solar earns the average price; below 1, it earns less.

### 3. Method (about 20 s)

[Point at the regression equation.]

Then I used a linear regression, a straight-line model, with two variables. "Trend" counts the months from 1 to 70, so it measures the change per month. "Sunny" is a yes-or-no variable: 1 from April to August. These are Poland's highest solar production months, and they include spring, where the deepest drops are.

### 4. Results (about 45 s)

[Move to the middle column. Point at the left table.]

On average, solar earns only **87%** of the market price, and it varies a lot.

[Point at the regression table.]

The trend is negative: minus 0.0061 per month, so about **0.07 per year**. In the sunny season, the ratio is about **0.20 lower**. Both p-values are below 0.001, so these effects are very unlikely to be chance. The model explains 59% of the variation.

[Point at the key-finding box.]

This box is my main result.

[Point at Figure 1, then at Figure 2.]

In Figure 1, solar, the salmon line, moves further below 1. In Figure 2, each colour is a year: 2021 stays near 1, but 2025 and 2026 fall to 0.35 to 0.39 in April to June.

[Move to the right column. Point at the boxplot.]

The boxplot agrees: the median is 0.995 in other months, but only 0.788 in the sunny season.

### 5. Honest limits (about 25 s)

[Point at the Conclusion section.]

Now, three limits. First, this is relative value. Solar can earn more money per megawatt-hour while its ratio falls. Second, the trend is not a cause. It captures everything that changed over time, like the 2022 gas crisis, not only new solar panels. Third, wind is only a reference. Its TGE index uses an almost flat hourly profile, so a ratio near 1 is built in.

### 6. Conclusion (about 10 s)

[Stay on the Conclusion section.]

So, the answer is yes to both questions. For producers, this points to storage, or to selling outside the sunny hours.

### 7. Code, reproducibility and AI use (about 30 s)

[Point at the QR code.]

All my code is on GitHub: you can scan this QR code. Four R scripts download, clean, analyse and plot the data. A tool called renv saves the exact package versions, so a fresh copy gives the same results. My AI use was partial: an AI assistant helped me debug, understand errors and plan the steps. I can explain every line.

Thank you. I am happy to answer your questions.

---

## 30-second version (when time is short)

[Point at the title, then the key-finding box, then the QR code.]

Has solar power lost value in Poland? With 70 months of TGE prices, I compute the capture ratio: what solar earns divided by the average market price. Solar earns only **87%** of it on average. The ratio has fallen by about **0.07 per year** since 2021, and is about **0.20 lower** from April to August. Limits: the ratio is relative, and the trend is not a cause. All code is on GitHub.

---

## Likely questions

### 1. Why did you use a ratio, and not just the solar price?

Because electricity prices changed a lot over these years, for example during the 2022 gas crisis. If I looked only at the solar price, I would mostly see these general movements. The ratio compares solar with the average price of the same month, so it shows solar's value relative to the market.

### 2. Why April to August, and not only the summer?

April to August are Poland's highest solar production months, so this is when cannibalisation should be strongest. Figure 2 also shows that the deepest drops are in April to June, down to 0.35 to 0.39 in 2025 and 2026. A June-to-August summer would miss these spring months.

### 3. Why a straight line for the trend?

A straight line answers my question simply: how much the ratio changes per month on average, and it is easy to explain. Figure 2 suggests the drop became faster in 2025 and 2026, so a straight line is a simplification. A next step could test a curve, or a separate effect for each year.

### 4. Does your trend prove that new solar panels caused the fall?

No, the trend only says that the ratio went down over time. It captures everything that changed in these years: new solar panels, but also the 2022 gas crisis or changes in demand. To show a cause, I would need to add solar capacity as a variable.

### 5. Your R² is 0.59. Is that a good model?

It means the model explains 59% of the variation in the ratio, with only two variables. That is quite a lot, but the rest comes from things I did not include, like gas prices and weather. So the model shows the main pattern, but it does not explain everything.

### 6. Monthly data are linked from one month to the next. Can you trust the p-values?

That is a fair point: neighbouring months are not independent, and this can make normal p-values too optimistic. So in 03_analysis.R I also computed Newey-West standard errors, which allow for this. They are larger, but both p-values stay below 0.001, so my conclusions do not change.

### 7. Why is wind always so close to 1? Why keep it?

Because TGE's wind index uses an almost flat fixed hourly profile, so almost the same weight for every hour. This makes it almost the plain average price by construction, which is why its standard deviation is only 0.004. I keep it only as a reference line near 1, not as a finding.

### 8. The boxplot gap is 0.206, but your coefficient is -0.201. Why are they different?

The boxplot compares medians and ignores time. The regression compares means and also controls for the trend, so it separates the seasonal effect from the general fall. Here the two numbers are very close, which is reassuring.

### 9. If the ratio falls, do solar producers lose money?

Not necessarily. The ratio is relative: solar can earn more money per megawatt-hour while its ratio falls, for example when all prices go up. It means solar is worth less compared with the average electricity, so producers may need storage or to sell outside the sunny hours.

### 10. If I run your code next month, will I get the same numbers?

Not exactly: the raw file I used is saved in the repository, and renv fixes the package versions, so scripts 02 to 04 give the same results. But 01_download.R always downloads TGE's latest file, so with a new month the numbers would change a little. To check my exact results, you can skip the download step.
