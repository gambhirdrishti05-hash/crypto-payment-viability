# The Viability of Cryptocurrency as a Day to Day Payment Method

Final project for my MS in Business Analytics at UMass Boston. Written in R.

The project asks three questions about crypto as a way to pay for everyday things. Each one is answered with a simple regression, and each one has limits that I state below. This is coursework, so I have not tried to make it more than that.

## What is in this repo

- `The Viability of Cryptocurrency as a Day-to-Day Payment Method.R`: the full R script
- The four .png files: selected charts the script produces
- `README.md`: this file

The research paper and the raw data files are not included. The data sources are listed below.

## What I found

**1. Did the Bitcoin price follow a trend in 2023?**
- A straight line fit on 365 daily prices rises about $45 a day and explains 65% of the movement (R squared 0.65).
- Limit: the Durbin Watson statistic is 0.03, which means each day's price depends very heavily on the day before. The usual p values are not reliable here, so I treat the trend as a description and not a test.

**2. Did countries with higher crypto tax rates in 2023 change them differently by 2024?**
- 61 countries. A 10 point higher rate in 2023 went with about a 3.2 point larger cut by 2024. The model explains 24% of the spread (R squared 0.24).
- Limit: this is most likely countries drifting back toward the middle, not the effect of a policy. Countries where crypto is banned are coded as -1 (2023) or 0 (2024), which affects the fit.

**3. Is peer to peer activity linked to a country's adoption ranking?**
- 20 countries. The model reports an R squared of 0.975.
- Limit: this result is circular and I do not treat it as evidence. The overall adoption ranking is built from its own components, and the retail DeFi and DeFi columns are identical.

## Known issue

The last section of the script, which joins the three datasets by country, merges without a key, so every row is paired with every other row. Its combined model and the country bar chart it produces are wrong. I left the code in place and did not include that chart. Ignore that section.

Also, the robust standard errors for the tax model (the `coeftest` line in the tax section) were computed from the adoption model by mistake. Ignore that one output. The regular regression summary, the tables and the charts are not affected.

## Charts

- `bitcoin_price_2023.png`: daily Bitcoin price with the fitted trend
- `tax_rates_2023_vs_2024.png`: crypto tax rate in 2023 against 2024, by country
- `tax_model_diagnostics.png`: diagnostic plots for the tax model
- `p2p_vs_adoption.png`: peer to peer activity against adoption ranking (see question 3 for why this is not evidence)

## Data sources

- Adoption index: Chainalysis, Global Crypto Adoption Index 2023
- Crypto tax rates: Coincub, Crypto Tax Report 2023 and Crypto Tax Report 2024 (with Blockpit)
- Bitcoin prices: daily BTC/USD history, believed to be from Investing.com

Countries where crypto is banned are coded as -1 (2023) or 0 (2024).

## Running it

The script reads three Excel files from a folder called `Final Project`: `Adoption Index.xlsx`, `Crypto Taxes.xlsx` and `BP.xlsx` (the Bitcoin prices). Download the data from the sources above, build the files, and place them there. Then install the packages and run the script.

Packages: tidyverse, lmtest, sandwich, ggplot2, lubridate, stargazer, broom, readxl.

## Author

Drishti Gambhir. Portfolio: https://drishtigambhir.netlify.app
