#' @title Allocate a Student Budget
#'
#' @description
#' Create a budget based on income and expenses.
#'
#' Calculates the total expenses, remaining income, and
#' amount allocated to savings. The function also divides
#' the remaining spending money among additional categories
#' such as entertainment, personal expenses, and extra spending.
#'
#' Users can either enter their own income and expenses
#' or use the included student_spending dataset to generate
#' a budget based on an individual student's financial information.
#' This function can help students understand their spending,
#' manage their income, and plan how much money to save.
#' 
#' Expense categories include housing, utilities and bills, food, 
#' transportation, books and supplies, entertainment, personal care,
#' technology, health and wellness, clothing and laundry, subscriptions,
#' and miscellaneous expenses.
#'
#' @param income A numeric value representing the user's
#' monthly income. Can be left NULL when using the dataset.
#'
#' @param expenses A named numeric vector containing the
#' user's expenses and their corresponding amounts.
#' Can be left NULL when using the dataset.
#'
#' @param savings_rate A numeric value between 0 and 1
#' representing the percentage of remaining income allocated
#' to savings. Defaults to 0.20 (20%).
#'
#' @param data An optional dataset containing student income
#' and expense information. Defaults to NULL.
#'
#' @param student The row number identifying which student
#' to use from the dataset. Defaults to 1.
#'
#' @examples
#' # Example using user input
#' monthly_expenses <- c(
#'   Housing = 900,
#'   Utilities = 75,
#'   Bills = 50,
#'   Food = 300,
#'   Transportation = 150,
#'   `Books and Supplies` = 75,
#'   `Clothing and Laundry` = 50,
#'   Subscriptions = 25
#' )
#'
#' ind_allocate_budget(
#'   income = 3000,
#'   expenses = monthly_expenses
#' )
#'
#' # Example using the student_spending dataset
#' data("student_spending")
#'
#' ind_allocate_budget(
#'   data = student_spending,
#'   student = 2
#' )
#'
#' @return A data frame containing expense categories,
#' savings, and the amount of money allocated to each category.
#'
#' @export

ind_allocate_budget <- function(income = NULL, expenses = NULL,
                            savings_rate = 0.20,
                            data = NULL, student = 1) {
  
  # Use student data if provided
  if (!is.null(data)) {
    
    if (student < 1 || student > nrow(data) ||
        student != as.integer(student)) {
      stop("Please enter a valid student number.")
    }
    
    # Get income and financial aid
    income <- data$monthly_income[student] +
      data$financial_aid[student]
    
    # Get expense categories
    expense_columns <- c(
      "housing", "utilities_bills", "food", "transportation",
      "books_supplies", "entertainment", "personal_care", "technology",
      "health_wellness", "clothing_laundry", "subscriptions", 
      "miscellaneous"
    )
    
    expenses <- as.numeric(data[student, expense_columns])
    names(expenses) <- expense_columns
  }
  
  # Check that income and expenses are provided
  if (is.null(income) || is.null(expenses)) {
    stop("Please provide income and expenses or student data.")
  }
  
  if (length(income) != 1 || is.na(income) ||
      !is.finite(income) || income <= 0 ||
      length(savings_rate) != 1 || is.na(savings_rate) ||
      savings_rate < 0 || savings_rate > 1 ||
      any(is.na(expenses)) || any(!is.finite(expenses)) ||
      any(expenses < 0)) {
    stop("Please enter valid financial values.")
  }
  
  # Give unnamed expenses default category names
  if (is.null(names(expenses))) {
    names(expenses) <- paste0("Expense ", seq_along(expenses))
  }
  
  # Calculate total expenses
  total_expenses <- sum(expenses)
  
  # Calculate remaining income
  remaining <- income - total_expenses
  
  if (remaining < 0) {
    stop("Your expenses exceed your income.")
  }
  
  # Calculate savings
  savings <- remaining * savings_rate
  
  # Calculate available spending money
  spending <- remaining - savings
  
  # Divide remaining spending money among categories
  categories <- c("Entertainment", "Personal", "Extra")
  category_amount <- spending / length(categories)
  
  # Create budget breakdown
  budget <- data.frame(
    Category = c(names(expenses), "Savings", categories),
    Amount = c(as.numeric(expenses), savings,
               rep(category_amount, 3))
  )
  
  return(budget)
  
}




