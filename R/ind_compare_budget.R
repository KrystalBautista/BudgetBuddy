#' @title Compare Planned and Actual Spending
#' @description
#' Compares an individual's allocated budget with actual
#' spending to identify categories where spending exceeded
#' or remained below the planned amount.
#'
#' @param budget A data frame returned by `ind_allocate_budget()`
#'   containing Category and Amount columns.
#' @param actual_spending A named numeric vector containing
#'   actual spending amounts. Names must match the budget
#'   categories, excluding Savings.
#'
#' @returns A data frame containing the category, planned
#'   amount, actual amount, difference, and spending status.
#'
#' @examples
#' expenses <- c(Housing = 900, Food = 300,
#'               Transportation = 150)
#' my_budget <- ind_allocate_budget(3000, expenses)
#' actual <- c(Housing = 950, Food = 275,
#'             Transportation = 180, Entertainment = 100,
#'             Personal = 100, Extra = 100)
#' ind_compare_budget(my_budget, actual)
#'
#' @export
ind_compare_budget <- function(budget, actual_spending) {
  
  if (!is.data.frame(budget) ||
      !all(c("Category", "Amount") %in% names(budget))) {
    stop("Budget must contain Category and Amount columns.")
  }
  
  if (nrow(budget) == 0 || anyNA(budget$Category) ||
      !is.numeric(budget$Amount) ||
      any(!is.finite(budget$Amount)) ||
      any(budget$Amount < 0) ||
      anyDuplicated(budget$Category)) {
    stop("Please provide a valid budget.")
  }
  
  if (!is.numeric(actual_spending) ||
      length(actual_spending) == 0 ||
      any(!is.finite(actual_spending)) ||
      any(actual_spending < 0) ||
      is.null(names(actual_spending)) ||
      anyNA(names(actual_spending)) ||
      any(trimws(names(actual_spending)) == "") ||
      anyDuplicated(names(actual_spending))) {
    stop("Actual spending must be a named numeric vector of non-negative amounts.")
  }
  
  spending_budget <- budget[
    budget$Category != "Savings", ,
    drop = FALSE
  ]
  
  if (!setequal(spending_budget$Category,
                names(actual_spending))) {
    stop("Actual spending categories must match budget categories, excluding Savings.")
  }
  
  actual <- actual_spending[
    match(spending_budget$Category, names(actual_spending))
  ]
  
  planned <- spending_budget$Amount
  difference <- actual - planned
  
  status <- ifelse(
    difference > 0, "Over budget",
    ifelse(difference < 0, "Under budget", "On budget")
  )
  
  data.frame(
    Category = spending_budget$Category,
    Planned = planned,
    Actual = as.numeric(actual),
    Difference = as.numeric(difference),
    Status = status,
    row.names = NULL
  )
}