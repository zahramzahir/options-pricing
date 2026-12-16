# European Option Pricing

This project explores three methods for pricing European call and put options using R:

- **Black–Scholes model** – uses a mathematical formula to calculate option prices.
- **Monte Carlo simulation** – uses random simulations to estimate option prices.
- **Binomial tree model** – uses a tree of possible share prices to calculate option prices.

## Data

Historical Barclays (`BARC.L`) share-price data is obtained from Yahoo Finance using the `quantmod` package. The dataset covers approximately five years, from January 2022 to December 2026.

## Repository Structure

| File | Description |
|---|---|
| `01_data_preparation.R` | Data collection, cleaning and parameter estimation |
| `02_black_scholes.R` | Black–Scholes pricing model |
| `03_monte_carlo.R` | Monte Carlo pricing model |
| `04_binomial_tree.R` | Binomial tree pricing model |
| `report.pdf` | Project methodology, assumptions and findings |

## Tools and Packages

- R
- quantmod
- derivmkts
- Yahoo Finance
