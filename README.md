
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

Example of a function

``` r

library(BudgetBuddy)


funding <- c(
  Government = 100000,
  Investors = 70000,
  Revenue = 30000
)

departments <- c(
  Marketing = 50000,
  Operations = 80000,
  Research = 40000,
  Administration = 30000
)

result <- analyze_firm_funding(
  funding_sources = funding,
  department_allocations = departments
)
```

``` r


result$funding_distribution
#>       source amount percentage
#> 1 Government  1e+05         50
#> 2  Investors  7e+04         35
#> 3    Revenue  3e+04         15

result$largest_funding_source
#> [1] "Government"

result$funding_dependency
#> [1] 50

result$department_distribution
#>       department allocation percentage
#> 1      Marketing      50000         25
#> 2     Operations      80000         40
#> 3       Research      40000         20
#> 4 Administration      30000         15
```
