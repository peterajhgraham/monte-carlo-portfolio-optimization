library(Matrix)

# Weights with the highest Sharpe ratio for a risk-free rate of 0, solved exactly:
# inverse covariance times mean return, scaled to sum to 1. Unlike the random
# search in Main.R, weights can be negative (short positions).
optimize_portfolio <- function(returns) {
  mean_returns <- colMeans(returns)
  cov_matrix <- cov(returns)
  
  # Convert to Matrix for optimization
  cov_matrix <- as(cov_matrix, "CsparseMatrix")
  
  optimal_weights <- solve(cov_matrix) %*% mean_returns
  as.vector(optimal_weights / sum(optimal_weights))
}

# Annualized return and risk of a portfolio, from daily returns
evaluate_portfolio_performance <- function(returns, weights) {
  portfolio_returns <- as.vector(as.matrix(returns) %*% weights)
  performance <- prod(1 + portfolio_returns)^(252 / length(portfolio_returns)) - 1
  risk <- sd(portfolio_returns) * sqrt(252)
  
  list(performance = performance, risk = risk)
}
