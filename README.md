
<!-- README.md is generated from README.Rmd. Please edit that file -->

# BudgetBuddy

<!-- badges: start -->

[![R-CMD-check](https://github.com/KrystalBautista/BudgetBuddy/actions/workflows/R-CMD-check.yaml/badge.svg)](https://github.com/KrystalBautista/BudgetBuddy/actions/workflows/R-CMD-check.yaml)
<!-- badges: end -->

## Introduction

Managing financial resources is an important part of maintaining
financial stability, whether for individuals, students, or institutions.
However, understanding available income, organizing expenses, setting
aside savings, and monitoring how money is spent can be challenging
without a structured approach. Similarly, institutions need ways to
examine their funding sources and understand how financial resources are
distributed across departments.

`BudgetBuddy` is an R package developed to help individuals and
institutions analyze their financial situation through a collection of
functions designed to examine different aspects of financial management.

The motivation behind BudgetBuddy is to make common financial planning
and analysis tasks more structured and accessible through R. Rather than
requiring users to perform each calculation manually, the package
provides functions that process financial information and return
organized results that users can interpret and use in their financial
decision-making.

This package has 4 functions:

For individual budgeting, `ind_allocate_budget()` creates a budget based
on income and expenses, and `ind_compare_budget()` compares an
individual’s allocated budget with actual spending.

For business budgeting, `analyze_org_funding()` analyzes sources of
organizational funding and departmental allocations and outputs a data
frame with percentages for each source of funds and department
allocation. And `org_sustainability_simulation()` which uses Monte Carlo
simulation to estimate an institution’s financial sustainability by
modeling how its cash balance may change over time as funding, revenue,
and expenses fluctuate. It estimates the probability of remaining
financially operational, the risk of falling below a minimum cash
threshold, and the expected ending cash balance.

#### Time frame

The BudgetBuddy functions are not restricted to a specific reporting
period. Users can apply the functions to monthly, quarterly, or yearly
financial data, provided that all relevant inputs correspond to the same
time frame. The functions process the financial amounts supplied by the
user and do not automatically convert between reporting periods.

In the student budgeting example, income and expenses are treated as
monthly amounts. However, users can also provide quarterly or yearly
figures directly, provided that income and expenses represent the same
reporting period.

## Installation

You can install the development version of BudgetBuddy from
[GitHub](https://github.com/) with:

``` r
#install.packages("devtools")
devtools::install_github("KrystalBautista/BudgetBuddy")
```

## Example of Individual Budgeting Functions

`ind_allocate_budget` creates an organized budget using an individual’s
income and expenses.

It accepts financial information either directly through the income and
expenses arguments or from a student dataset through the data argument.

Given a dataset, the function first selects the specified student and
retrieves their monthly income and financial aid. These two amounts are
added to determine the student’s total available income. It then
extracts the student’s expenses across twelve categories: housing,
utilities and bills, food, transportation, books and supplies,
entertainment, personal care, technology, health and wellness, clothing
and laundry, subscriptions, and miscellaneous expenses.

The function then calculates total expenses by summing the amounts
across all expense categories. Total expenses are subtracted from
available income to determine the remaining income.

The remaining income is then divided into two portions. First, the
function calculates savings by multiplying the remaining income by the
specified savings_rate, which defaults to 20%. The amount left after
setting aside savings becomes the available spending money.

### Using The student_spending Dataset

``` r
library(BudgetBuddy)

data("student_spending")

ind_allocate_budget(
   data = student_spending,
   student = 2
)
#>            Category Amount
#> 1           housing  557.0
#> 2   utilities_bills    0.0
#> 3              food  365.0
#> 4    transportation   85.0
#> 5    books_supplies  252.0
#> 6     entertainment   74.0
#> 7     personal_care   92.0
#> 8        technology  226.0
#> 9   health_wellness  129.0
#> 10 clothing_laundry    0.0
#> 11    subscriptions    0.0
#> 12    miscellaneous   68.0
#> 13          Savings    6.6
#> 14    Entertainment    8.8
#> 15         Personal    8.8
#> 16            Extra    8.8
```

### Using Individual Financial Information

``` r
expenses <- c(
  Housing = 900,
  `Utilities and Bills` = 100,
  Food = 300,
  Transportation = 150,
  `Clothing and Laundry` = 75,
  Subscriptions = 25
)

my_budget <- ind_allocate_budget(
  income = 3000,
  expenses = expenses
)

my_budget
#>                Category   Amount
#> 1               Housing 900.0000
#> 2   Utilities and Bills 100.0000
#> 3                  Food 300.0000
#> 4        Transportation 150.0000
#> 5  Clothing and Laundry  75.0000
#> 6         Subscriptions  25.0000
#> 7               Savings 290.0000
#> 8         Entertainment 386.6667
#> 9              Personal 386.6667
#> 10                Extra 386.6667
```

### Individual Budget Comparison

ind_compare_budget() builds upon the allocation function by comparing an
individual’s planned budget with their actual spending.

The function takes a budget data frame generated by
ind_allocate_budget() and a named numeric vector containing actual
spending amounts. It matches the expense categories and calculates the
difference between actual and planned spending.

A positive difference indicates that the user spent more than planned,
while a negative difference indicates that they spent less than planned.
The function also identifies whether each category is over budget, under
budget, or on budget.

The Savings category is excluded because it represents money set aside
rather than an expense.

``` r
actual_spending <- c(
  Housing = 950,
  `Utilities and Bills` = 90,
  Food = 275,
  Transportation = 180,
  `Clothing and Laundry` = 85,
  Subscriptions = 25,
  Entertainment = 400,
  Personal = 350,
  Extra = 300
)

ind_compare_budget(
  budget = my_budget,
  actual_spending = actual_spending
)
#>               Category  Planned Actual Difference       Status
#> 1              Housing 900.0000    950   50.00000  Over budget
#> 2  Utilities and Bills 100.0000     90  -10.00000 Under budget
#> 3                 Food 300.0000    275  -25.00000 Under budget
#> 4       Transportation 150.0000    180   30.00000  Over budget
#> 5 Clothing and Laundry  75.0000     85   10.00000  Over budget
#> 6        Subscriptions  25.0000     25    0.00000    On budget
#> 7        Entertainment 386.6667    400   13.33333  Over budget
#> 8             Personal 386.6667    350  -36.66667 Under budget
#> 9                Extra 386.6667    300  -86.66667 Under budget
```
