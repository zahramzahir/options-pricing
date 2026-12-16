# Load data and model parameters
source("01_data_preparation.R")
library(derivmkts)

# Define steps and intervals in the binomial tree
n <- 252
dt <- T/n

# Assign up, down multipliers and risk-neutral probabilities
u <- exp(sigma*sqrt(dt))
d <- exp(-sigma*sqrt(dt))

p <- (exp(r*sqrt(dt)) - d)/(u - d)
q <- 1 - p

# Binomial Tree Model option prices
call_price_binom <- binomopt(s = S0,
                             k = K,
                             v = sigma,
                             r = r,
                             tt = T,
                             d = 0,
                             nstep = n,
                             american = FALSE,
                             putopt = FALSE,
                             crr = TRUE)

put_price_binom <- binomopt(s = S0,
                            k = K,
                            v = sigma, 
                            r = r, 
                            tt = T, 
                            d = 0, 
                            nstep = n,
                            american = FALSE,
                            putopt = TRUE,
                            crr = TRUE)

# Display Binomial Tree Model results
binom_results <- data.frame(
  Parameter = c("Call option price", "Put option price"),
  Value = c(call_price_binom, put_price_binom)
)
print(binom_results)
