# Load data and model parameters
source("01_data_preparation.R")

# Simulate 1,000,000 random results from the standard normal distribution 
N <- 1000000
set.seed(123)
Z <- rnorm(N)

# Generate share prices at expiry
ST <- S0 * exp((r - sigma^2/2)*T + sigma*sqrt(T)*Z)

# Calculate payoff for each simulation
call_payoff <- pmax(ST - K, 0)
put_payoff <- pmax(K - ST, 0)

# Compute average payoff
mean(call_payoff)
mean(put_payoff)

# Monte Carlo option prices
call_price_MC <- exp(-r*T)*mean(call_payoff)
put_price_MC <- exp(-r*T)*mean(put_payoff)

# Display Monte Carlo Model results
MC_results <- data.frame(
  Parameter = c("Call option price", "Put option price"),
  Value = c(call_price_MC, put_price_MC)
)
print(MC_results)
