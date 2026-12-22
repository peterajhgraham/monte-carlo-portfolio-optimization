library(testthat)
source("../src/Utility_Functions.R")

test_that("Data preparation keeps the dates and adjusted prices", {
  downloaded <- data.table(Date = as.Date("2020-01-01") + 0:2, AAPL.Close = 1:3, AAPL.Adjusted = c(0.9, 1.9, 2.9))
  prepared_data <- prepare_data_for_analysis(downloaded)
  
  expect_equal(names(prepared_data), c("Date", "Adjusted"))
  expect_equal(prepared_data$Adjusted, c(0.9, 1.9, 2.9))
})

test_that("Utility functions work correctly", {
  # Fetch some sample data
  ticker <- "AAPL"
  start_date <- "2020-01-01"
  end_date <- "2023-01-01"
  
  # Use a smaller time range or different ticker if needed
  apple_data <- tryCatch(
    get_stock_data(ticker, start_date, end_date),
    error = function(e) skip(paste("No download from Yahoo Finance:", conditionMessage(e)))
  )
  
  expect_true(nrow(apple_data) > 0)
  expect_true(ncol(apple_data) > 1)
  
  # Check the data preparation function
  prepared_data <- prepare_data_for_analysis(apple_data)
  expect_true("Date" %in% names(prepared_data))
  expect_true("Adjusted" %in% names(prepared_data))
})
