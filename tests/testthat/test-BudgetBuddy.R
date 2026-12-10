test_that("compare_budget calculates spending differences", {
  
  budget <- data.frame(
    Category = c("Housing", "Food", "Savings"),
    Amount = c(900, 300, 200)
  )
  
  actual <- c(
    Housing = 950,
    Food = 275
  )
  
  result <- compare_budget(budget, actual)
  
  expect_equal(result$Planned, c(900, 300))
  expect_equal(result$Actual, c(950, 275))
  expect_equal(result$Difference, c(50, -25))
  expect_equal(
    result$Status,
    c("Over budget", "Under budget")
  )
})

test_that("compare_budget rejects invalid inputs", {
  
  budget <- data.frame(
    Category = c("Housing", "Savings"),
    Amount = c(900, 200)
  )
  
  expect_error(
    compare_budget(budget, c(Housing = -100))
  )
  
  expect_error(
    compare_budget(budget, c(Food = 100))
  )
})

test_that("student_spending dataset is available", {
  expect_true(is.data.frame(student_spending))
  expect_true(nrow(student_spending) > 0)
})



test_that("Check funding is not negative", {
  
  funding_bad <- c(
    Government = 100000,
    Investors = -50000,
    Revenue = 30000
  )
  
  expect_error(
    analyze_firm_funding(funding_bad, departments)
  )
  
})

test_that("Check funding and department names are provided", {
  
  funding_bad <- c(100000, 50000, 30000)
  departments_bad <- c(50000, 80000, 40000, 30000)
  
  expect_error(
    analyze_firm_funding(funding_bad, departments_bad)
  )
  
})

