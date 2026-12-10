
<!-- README.md is generated from README.Rmd. Please edit that file -->

# BudgetBuddy

<!-- badges: start -->

<!-- badges: end -->

The `BudgetBuddy` package provides users with various key functions that
allow them to analyze their overall financial situation.

## Installation

You can install the development version of BudgetBuddy from
[GitHub](https://github.com/) with:

``` r
#install.packages("devtools")
devtools::install_github("KrystalBautista/BudgetBuddy")
```

## Usage

This package has 3 functions:

For individual budgeting, allocate_budget() creates a budget based on
income and expenses, and compare_budget() compares an individual’s
allocated budget with actual spending.

For business budgeting, analyze_firm_funding() analyzes organizational
funding and departmental allocations.

``` r
# Example of allocate_budget() using the student_spending dataset
library(BudgetBuddy)

data("student_spending")

allocate_budget(
   data = student_spending,
   student = 2
)
#>           Category Amount
#> 1          housing  557.0
#> 2             food  365.0
#> 3   transportation   85.0
#> 4   books_supplies  252.0
#> 5    entertainment   74.0
#> 6    personal_care   92.0
#> 7       technology  226.0
#> 8  health_wellness  129.0
#> 9    miscellaneous   68.0
#> 10         Savings    6.6
#> 11   Entertainment    8.8
#> 12        Personal    8.8
#> 13           Extra    8.8
```
