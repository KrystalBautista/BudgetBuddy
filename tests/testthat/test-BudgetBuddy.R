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


test_that("org_sustainability_simulation returns the expected outputs", {
  set.seed(123)
  
  result <- org_sustainability_simulation(
    initial_cash = 1000,
    monthly_funding = 100,
    monthly_revenue = 50,
    monthly_expenses = 75,
    months = 12,
    simulations = 100
  )
  
  expect_named(result, c(
    "probability_operational",
    "probability_failure",
    "average_ending_cash",
    "median_ending_cash",
    "results",
    "cash_paths",
    "assumptions"
  ))
  
  expect_equal(length(result$probability_operational), 1)
  expect_equal(length(result$probability_failure), 1)
  
  expect_true(result$probability_operational >= 0)
  expect_true(result$probability_operational <= 1)
  
  expect_true(result$probability_failure >= 0)
  expect_true(result$probability_failure <= 1)
  
  expect_equal(
    result$probability_operational + result$probability_failure,
    1
  )
  
  expect_equal(nrow(result$results), 100)
  expect_equal(dim(result$cash_paths), c(100, 12))
})


test_that("org_sustainability_simulation calculates cash balances correctly", {
  result <- org_sustainability_simulation(
    initial_cash = 1000,
    monthly_funding = 100,
    monthly_revenue = 50,
    monthly_expenses = 75,
    months = 3,
    simulations = 10,
    
    # Remove annual changes
    annual_funding_change = 0,
    annual_revenue_growth = 0,
    annual_inflation = 0,
    
    # Remove random variation
    funding_volatility = 0,
    revenue_volatility = 0,
    expense_volatility = 0
  )
  
  # Cash increases by 75 each month.
  expect_equal(
    result$cash_paths[1, ],
    c(1075, 1150, 1225)
  )
  
  expect_equal(result$average_ending_cash, 1225)
  expect_equal(result$median_ending_cash, 1225)
  
  expect_equal(result$probability_operational, 1)
  expect_equal(result$probability_failure, 0)
})

test_that("org_sustainability_simulation identifies financial failure", {
  result <- org_sustainability_simulation(
    initial_cash = 1000,
    monthly_funding = 100,
    monthly_revenue = 50,
    monthly_expenses = 75,
    months = 3,
    simulations = 10,
    minimum_cash = 1100,
    funding_volatility = 0,
    revenue_volatility = 0,
    expense_volatility = 0
  )
  
  expect_equal(result$probability_operational, 0)
  expect_equal(result$probability_failure, 1)
})


test_that("org_sustainability_simulation rejects invalid inputs", {
  expect_error(
    org_sustainability_simulation(
      initial_cash = -100,
      monthly_funding = 100,
      monthly_revenue = 50,
      monthly_expenses = 75
    )
  )
  
  expect_error(
    org_sustainability_simulation(
      initial_cash = 1000,
      monthly_funding = 100,
      monthly_revenue = 50,
      monthly_expenses = 75,
      months = 0
    )
  )
  
  expect_error(
    org_sustainability_simulation(
      initial_cash = 1000,
      monthly_funding = 100,
      monthly_revenue = 50,
      monthly_expenses = 75,
      simulations = 0
    )
  )
  
  expect_error(
    org_sustainability_simulation(
      initial_cash = 1000,
      monthly_funding = 100,
      monthly_revenue = 50,
      monthly_expenses = 75,
      funding_volatility = -0.05
    )
  )
})

