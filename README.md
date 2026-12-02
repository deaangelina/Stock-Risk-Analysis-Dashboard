# Stock Risk Analysis Dashboard

An interactive R Shiny dashboard for analyzing stock returns and measuring potential investment losses using Value at Risk (VaR).

**Live application:** https://deaangelina.shinyapps.io/2026-17/

## Project Overview

This application allows users to upload stock price data in CSV format, select a stock price column, explore return characteristics, perform assumption tests, and estimate potential losses using several Value at Risk (VaR) approaches.

Stock prices are transformed into logarithmic returns before the analysis.

## Features

### Statistical Analysis & Exploratory Data Analysis (EDA)
- Mean return and standard deviation
- Skewness and kurtosis
- Return time-series plot, histogram, density plot, and Q-Q plot
- Descriptive statistics

### Assumption Tests
- Shapiro-Wilk normality test
- Ljung-Box autocorrelation test

### Value at Risk (VaR)
Four calculation methods are available:
- Historical Simulation
- Variance-Covariance
- Monte Carlo Simulation
- Cornish-Fisher Expansion

Users can adjust the confidence level, investment value, and number of Monte Carlo simulations.

## How to Use

1. Open the [live application](https://deaangelina.shinyapps.io/2026-17/).
2. Upload a CSV file containing stock closing prices.
3. Select the numeric column representing the stock price.
4. Set the investment value and confidence level.
5. Select a VaR method. For Monte Carlo, specify the number of simulations.
6. Explore the EDA, assumption test, and VaR results through the dashboard tabs.

### Input Data Format

The CSV file must contain at least one numeric column representing stock closing prices. A date column is optional.

| Date | BBNI |
|---|---:|
| 2026-01-02 | 4250 |
| 2026-01-05 | 4300 |
| 2026-01-06 | 4275 |

The selected price column is used to calculate logarithmic returns.

## Tools & Technologies

- **R** — data processing and statistical computation
- **Shiny** — interactive web application
- **shinydashboard** — dashboard layout and navigation
- **ggplot2** — data visualization
- **moments** — skewness and kurtosis calculations

## Run Locally

Install R, then install the required packages:

```r
install.packages(c("shiny", "shinydashboard", "ggplot2", "moments"))
```

Run the application from the project directory:

```r
shiny::runApp()
```

## Repository Structure

```text
stock-risk-analysis-dashboard/
├── app.R
├── README.md
└── .gitignore
```

## Notes

- Users upload their own CSV data.
- VaR is a statistical risk estimate based on the selected historical return series and method; it is not a guarantee of maximum possible loss.

## Author

**Dea Angelina Syafitri**
