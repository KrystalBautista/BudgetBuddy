test_that("ind_compare_budget calculates spending differences", {
  
  budget <- data.frame(
    Category = c("Housing", "Food", "Savings"),
    Amount = c(900, 300, 200)
  )
  
  actual <- c(
    Housing = 950,
    Food = 275
  )
  
  result <- ind_compare_budget(budget, actual)
  
  expect_equal(result$Planned, c(900, 300))
  expect_equal(result$Actual, c(950, 275))
  expect_equal(result$Difference, c(50, -25))
  expect_equal(
    result$Status,
    c("Over budget", "Under budget")
  )
})

test_that("ind_compare_budget rejects invalid inputs", {
  
  budget <- data.frame(
    Category = c("Housing", "Savings"),
    Amount = c(900, 200)
  )
  
  expect_error(
    ind_compare_budget(budget, c(Housing = -100))
  )
  
  expect_error(
    ind_compare_budget(budget, c(Food = 100))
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


test_that("ind_allocate_budget calculates budget correctly", {
  
  income <- 3000
  
  expenses <- c(
    Housing = 900,
    Food = 300,
    Transportation = 150
  )
  
  result <- ind_allocate_budget(income, expenses)
  
  # Check categories
  expect_equal(
    result$Category,
    c("Housing", "Food", "Transportation",
      "Savings", "Entertainment", "Personal", "Extra")
  )
  
  # Check allocated amounts
  expect_equal(
    result$Amount,
    c(900, 300, 150, 330, 440, 440, 440)
  )
  
  # Check total budget equals income
  expect_equal(sum(result$Amount), income)
})


test_that("ind_allocate_budget uses custom savings rate", {
  
  income <- 3000
  
  expenses <- c(
    Housing = 900,
    Food = 300
  )
  
  result <- ind_allocate_budget(
    income,
    expenses,
    savings_rate = 0.10
  )
  
  expect_equal(result$Amount[3], 180)
  
  expect_equal(
    result$Amount[4:6],
    c(540, 540, 540)
  )
})


test_that("ind_allocate_budget works with student_spending dataset", {
  
  result <- ind_allocate_budget(
    data = student_spending,
    student = 2
  )
  
  expect_true(is.data.frame(result))
  expect_true(nrow(result) > 0)
  expect_true(all(c("Category", "Amount") %in% names(result)))
  expect_true(all(result$Amount >= 0))
})


test_that("ind_allocate_budget rejects invalid inputs", {
  
  expenses <- c(
    Housing = 900,
    Food = 300
  )
  
  # Missing income or expenses
  expect_error(ind_allocate_budget(income = 3000))
  expect_error(ind_allocate_budget(expenses = expenses))
  
  # Invalid income
  expect_error(ind_allocate_budget(0, expenses))
  expect_error(ind_allocate_budget(-1000, expenses))
  
  # Invalid expenses
  expect_error(ind_allocate_budget(3000, c(Housing = -100)))
  expect_error(ind_allocate_budget(3000, c(Housing = NA)))
  
  # Invalid savings rate
  expect_error(ind_allocate_budget(3000, expenses, savings_rate = -0.1))
  expect_error(ind_allocate_budget(3000, expenses, savings_rate = 1.5))
  
  # Expenses exceed income
  expect_error(
    ind_allocate_budget(1000, c(Housing = 1200))
  )
})


test_that("ind_allocate_budget rejects invalid student numbers", {
  
  expect_error(
    ind_allocate_budget(data = student_spending, student = 0)
  )
  
  expect_error(
    ind_allocate_budget(data = student_spending, student = nrow(student_spending) + 1)
  )
  
  expect_error(
    ind_allocate_budget(data = student_spending, student = 1.5)
  )
})

