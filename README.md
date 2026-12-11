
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

This package has 3 functions:

For individual budgeting, `allocate_budget()` creates a budget based on
income and expenses, and `compare_budget()` compares an individual’s
allocated budget with actual spending.

For business budgeting, `analyze_firm_funding()` analyzes sources of
organizational funding and departmental allocations and outputs a data
frame with percentages forr each source of funds and department
allocation.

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

## Usage

`allocate_budget` uses an income-and-expense approach to construct a
budget.

It accepts financial information either directly through the income and
expenses arguments or from a student dataset through the data argument.

Given a dataset, the function first selects the specified student and
retrieves their monthly income and financial aid. These two amounts are
added to determine the student’s total available income. It then
extracts the student’s expenses across nine categories: housing, food,
transportation, books and supplies, entertainment, personal care,
technology, health and wellness, and miscellaneous expenses.

The function then calculates total expenses by summing the amounts
across all expense categories. Total expenses are subtracted from
available income to determine the remaining income.

The remaining income is then divided into two portions. First, the
function calculates savings by multiplying the remaining income by the
specified savings_rate, which defaults to 20%. The amount left after
setting aside savings becomes the available spending money.

### Example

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
