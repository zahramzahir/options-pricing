# Load data and model parameters
source("01_data_preparation.R")

# Calculate Black-Scholes d1, d2 parameters 
d1 <- (log(S0/K) + (r + sigma^2/2)*T) / sigma*sqrt(T)
d2 <- d1 - sigma*sqrt(T)

# Black-Scholes option prices
call_price_BS <- S0*pnorm(d1) - K*exp(-r*T)*pnorm(d2)
put_price_BS <- -S0*pnorm(-d1) + K*exp(-r*T)*pnorm(-d2)

# Display Black-Scholes Model results
BS_results <- data.frame(
  Parameter = c("d1",
                "d2",
                "Call option price",
                "Put option price"),
  Value = c(d1, d2, call_price_BS, put_price_BS)
)
print(BS_results)
