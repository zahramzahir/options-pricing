# Load package
library(quantmod)

# Download and clean data
BARC <- getSymbols("BARC.L",
                   src = "yahoo", 
                   from = "2022-01-01",
                   auto.assign = FALSE)
BARC <- na.omit(BARC) # Remove missing values

prices <- BARC$BARC.L.Adjusted # Select the adjusted closing price

returns <- diff(log(prices))
returns <- returns[is.finite(returns)]
sigma <- sd(returns) * sqrt(252)

S0 <- as.numeric(tail(prices_clean, 1)) # Share price for 2026-12-15
K <- S0
T <- 1
r <- log(1 + 0.04522)

# Display model parameters
parameters <- data.frame(
  Parameter = c("Initial share price",
                "Strike price",
                "Time to maturity",
                "Risk-free interest rate",
                "Annualised volatility"),
  Value = c(S0, K, T, r, sigma)
)
print(parameters)


