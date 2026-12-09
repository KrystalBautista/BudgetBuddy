#' @title Analyze Firm Funding
#' @description
#' Analyze Organizational Funding and Departmental Allocations
#' 
#'
#'Examines an organization's funding structure and the distribution of financial resources across departments.
#' The function calculates the percentage contribution of each funding source, identifies the organization's
#' largest source of funding, and measures its dependence on that source. 
#' It also calculates the proportion of the total departmental budget allocated to each
#' department.
#' The analysis can help firms and institutions understand their funding composition, identify potential funding
#' concentration, and assess how financial resources are distributed across their departments. 
#' These results can support budgeting decisions, resource planning,and the identification of areas that may require
#' further financial evaluation.
#'
#' @param funding_sources A named numeric vector
#' containing the amount of funding received from each
#' source. Names should identify the funding sources.
#'
#' @param department_allocations A named numeric vector
#' containing the amount of funding allocated to each
#' department. Names should identify the departments.
#' 
#' 
#' 
#' 
#' @examples
#' funding <- c(
#'   Government = 100000,
#'   Investors = 70000,
#'   Revenue = 30000
#' )
#'
#' departments <- c(
#'   Marketing = 50000,
#'   Operations = 80000,
#'   Research = 40000,
#'   Administration = 30000
#' )
#'
#' analyze_firm_funding_department_allocation(funding, departments)
#'
#' @export
analyze_firm_funding <- function(
    funding_sources,
    department_allocations
) {
  
  # 1. Check that funding sources are numeric
  if (!is.numeric(funding_sources)) {
    stop("Funding sources must contain numeric values.")
  }
  
  # 2. Check that departmental allocations are numeric
  if (!is.numeric(department_allocations)) {
    stop("Departmental allocations must contain numeric values.")
  }
  
  # 3. Check that all amounts are finite
  if (any(!is.finite(funding_sources))) {
    stop("Funding sources cannot contain NA, NaN, or Inf.")
  }
  
  if (any(!is.finite(department_allocations))) {
    stop("Departmental allocations cannot contain NA, NaN, or Inf.")
  }
  
  # 4. Check that amounts are non-negative
  if (any(funding_sources < 0)) {
    stop("Funding amounts cannot be negative.")
  }
  
  if (any(department_allocations < 0)) {
    stop("Departmental allocations cannot be negative.")
  }
  
  # 5. Check that the vectors have names
  if (is.null(names(funding_sources)) ||
      any(is.na(names(funding_sources))) ||
      any(trimws(names(funding_sources)) == "")) {
    stop("Every funding source must have a name.")
  }
  
  if (is.null(names(department_allocations)) ||
      any(is.na(names(department_allocations))) ||
      any(trimws(names(department_allocations)) == "")) {
    stop("Every department must have a name.")
  }
  
  # 6. Check that names are unique
  if (anyDuplicated(names(funding_sources)) > 0) {
    stop("Funding source names must be unique.")
  }
  
  if (anyDuplicated(names(department_allocations)) > 0) {
    stop("Department names must be unique.")
  }
  
  # 7. Calculate total amounts
  total_funding <- sum(funding_sources)
  total_allocations <- sum(department_allocations)
  
  # 8. Check that totals are greater than zero
  if (total_funding <= 0) {
    stop("Total funding must be greater than zero.")
  }
  
  if (total_allocations <= 0) {
    stop("Total departmental allocations must be greater than zero.")
  }
  
  # 9. Calculate funding distribution
  funding_distribution <- data.frame(
    source = names(funding_sources),
    amount = as.numeric(funding_sources),
    percentage = as.numeric(funding_sources) /
      total_funding * 100
  )
  
  # 10. Identify the largest funding source
  largest_source <- names(funding_sources)[
    funding_sources == max(funding_sources)
  ]
  
  # 11. Calculate departmental distribution
  department_distribution <- data.frame(
    department = names(department_allocations),
    allocation = as.numeric(department_allocations),
    percentage = as.numeric(department_allocations) /
      total_allocations * 100
  )
  
  # 12. Return the results
  return(list(
    funding_distribution = funding_distribution,
    largest_funding_source = largest_source,
    funding_dependency = max(funding_distribution$percentage),
    department_distribution = department_distribution
  ))
}



















