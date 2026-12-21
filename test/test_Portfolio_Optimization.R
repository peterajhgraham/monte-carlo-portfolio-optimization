library(testthat)
source("../src/Portfolio_Optimization.R")

test_that("Portfolio optimization works correctly", {
  returns <- matrix(rnorm(252 * 5), nrow = 252, ncol = 5)
  optimal_weights <- optimize_portfolio(returns)
  
  expect_equal(length(optimal_weights), 5)
  expect_equal(sum(optimal_weights), 1, tolerance = 1e-6)
})

test_that("No random portfolio beats the optimized one", {
  set.seed(123)
  returns <- sapply(1:5, function(i) rnorm(252, 0.0005 * i, 0.01))
  sharpe <- function(w) mean(returns %*% w) / sd(returns %*% w)
  random <- replicate(5000, { w <- runif(5); sharpe(w / sum(w)) })
  
  expect_gt(sharpe(optimize_portfolio(returns)), max(random))
})

test_that("Portfolio performance evaluation works correctly", {
  set.seed(123)
  returns <- matrix(rnorm(252 * 5), nrow = 252, ncol = 5)
  weights <- rep(1/5, 5)
  performance <- evaluate_portfolio_performance(returns, weights)
  
  expect_true(is.list(performance))
  expect_true("performance" %in% names(performance))
  expect_true("risk" %in% names(performance))
  expect_equal(evaluate_portfolio_performance(matrix(0.001, 252, 5), weights)$performance, 1.001^252 - 1)
})
