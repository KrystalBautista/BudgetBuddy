---
title: "allocate_budget.R"
format: html
---

allocate_budget <- function(income, expenses,
savings_rate = 0.20) {

if (income <= 0 || savings_rate < 0 ||
savings_rate > 1 || any(expenses < 0)) {
stop("Please enter valid financial values.")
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


#Example

monthly_expenses <- c(
Housing = 900,
Utilities = 100,
Food = 300,
Transportation = 150,
Bills = 100
)

allocate_budget(
income = 3000,
expenses = monthly_expenses
)


