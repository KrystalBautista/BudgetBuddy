#' @title Financial sustainability
#' @description
#' Examines an organization's financial sustainability over a specified
#' period using Monte Carlo simulations. The function simulates changes
#' in monthly funding, revenue, and expenses based on user-defined annual
#' growth rates and volatility assumptions.
#'
#' The function calculates the probability that an organization remains
#' operational throughout the simulation period by determining whether
#' its cash balance stays above a specified minimum threshold each month.
#' It also estimates the probability of financial failure and summarizes
#' the average and median ending cash balances across all simulations.
#'
#' These results can help organizations evaluate their financial stability,
#' understand the potential effects of changes in funding, revenue, and
#' expenses, and assess the risk of falling below a minimum cash balance.
#' The analysis can support financial planning, budgeting, and
#' sustainability decisions under different financial scenarios.
#' 
#' @param initial_cash A numeric value representing the organization's
#' starting cash balance.
#'
#' @param monthly_funding A numeric value representing the amount of
#' funding the organization receives each month.
#'
#' @param monthly_revenue A numeric value representing the organization's
#' monthly revenue.
#'
#' @param monthly_expenses A numeric value representing the organization's
#' monthly expenses.
#'
#' @param months A positive whole number specifying the number of months
#' over which financial sustainability will be simulated. Defaults to 12.
#'
#' @param simulations A positive whole number specifying the number of
#' Monte Carlo simulations to perform. Defaults to 10000.
#'
#' @param minimum_cash A non-negative numeric value representing the
#' minimum cash balance the organization must maintain to be considered
#' operational. Defaults to 0.
#'
#' @param annual_funding_change A numeric value representing the expected
#' annual percentage change in funding. Can be negative or positive.
#' Defaults to 0.
#'
#' @param annual_revenue_growth A numeric value representing the expected
#' annual percentage growth in revenue. Defaults to 0.
#'
#' @param annual_inflation A numeric value representing the expected
#' annual rate of inflation, used to model changes in monthly expenses.
#' Defaults to 0.03.
#'
#' @param funding_volatility A non-negative numeric value representing
#' the standard deviation of monthly percentage changes in funding.
#' Defaults to 0.05.
#'
#' @param revenue_volatility A non-negative numeric value representing
#' the standard deviation of monthly percentage changes in revenue.
#' Defaults to 0.05.
#'
#' @param expense_volatility A non-negative numeric value representing
#' the standard deviation of monthly percentage changes in expenses.
#' Defaults to 0.03.
#'
#' @return A list containing the following components:
#' \describe{
#'   \item{probability_operational}{The proportion of simulations in which
#'   the organization maintained its minimum cash balance throughout the
#'   simulation period.}
#'   \item{probability_failure}{The proportion of simulations in which
#'   the organization's cash balance fell below the minimum threshold
#'   at least once.}
#'   \item{average_ending_cash}{The average cash balance at the end of
#'   the simulation period across all simulations.}
#'   \item{median_ending_cash}{The median cash balance at the end of
#'   the simulation period across all simulations.}
#'   \item{results}{A data frame containing the ending cash balance,
#'   minimum cash balance, and operational status for each simulation.}
#'   \item{cash_paths}{A matrix containing the simulated monthly cash
#'   balances for every simulation.}
#'   \item{assumptions}{A list containing the financial assumptions and
#'   simulation settings used in the analysis.}
#' }
#' 
#' @examples
#'set.seed(123)
#'institution_results <- 
#'org_sustainability_simulation(
#'initial_cash = 100000,
#'monthly_funding = 50000,
#' monthly_revenue = 20000,
#' monthly_expenses = 60000,
#' months = 24,
#' simulations = 10000,
#' minimum_cash = 15000,
#' annual_funding_change = -0.02,
#'  annual_revenue_growth = 0.03,
#'  annual_inflation = 0.04,
#'  funding_volatility = 0.08,
#'  revenue_volatility = 0.06,
#'   expense_volatility = 0.03
#'   )
#' 
#' 
#' institution_results$probability_operational
#' institution_results$probability_failure
#' institution_results$average_ending_cash
#' institution_results$median_ending_cash
#' 
#' 
#' 
#' 
#' @export
#' @importFrom stats rnorm median
org_sustainability_simulation <- function(
    initial_cash,
    monthly_funding,
    monthly_revenue,
    monthly_expenses,
    months = 12,
    simulations = 10000,
    minimum_cash = 0,
    annual_funding_change = 0,
    annual_revenue_growth = 0,
    annual_inflation = 0.03,
    funding_volatility = 0.05,
    revenue_volatility = 0.05,
    expense_volatility = 0.03
    ) {
      
      # Check financial inputs
      if (any(!is.finite(c(
        initial_cash, monthly_funding, monthly_revenue,
        monthly_expenses, minimum_cash
      ))) ||
      any(c(initial_cash, monthly_funding, monthly_revenue,
            monthly_expenses, minimum_cash) < 0)) {
        stop("Financial amounts must be finite and non-negative.")
      }
      
      # Check simulation settings
      if (length(months) != 1 || !is.finite(months) ||
          months < 1 || months != floor(months)) {
        stop("months must be a positive whole number.")
      }
      
      if (length(simulations) != 1 || !is.finite(simulations) ||
          simulations < 1 || simulations != floor(simulations)) {
        stop("simulations must be a positive whole number.")
      }
      
      # Check annual growth and inflation assumptions
      annual_rates <- c(
        annual_funding_change,
        annual_revenue_growth,
        annual_inflation
      )
      
      if (any(!is.finite(annual_rates)) || any(annual_rates <= -1)) {
        stop("Annual rates must be finite and greater than -1.")
      }
      
      # Check monthly volatility assumptions
      volatility <- c(
        funding_volatility,
        revenue_volatility,
        expense_volatility
      )
      
      if (any(!is.finite(volatility)) || any(volatility < 0)) {
        stop("Volatility values must be finite and non-negative.")
      }
      
      # Convert annual expected rates into monthly rates
      funding_rate <- (1 + annual_funding_change)^(1/12) - 1
      
      revenue_rate <- (1 + annual_revenue_growth)^(1/12) - 1
      
      inflation_rate <- (1 + annual_inflation)^(1/12) - 1
      
      # Store simulated cash balances
      cash_paths <- matrix(
        NA_real_,
        nrow = simulations,
        ncol = months
      )
      
      # Run Monte Carlo simulations
      for (i in seq_len(simulations)) {
        
        cash <- initial_cash
        
        funding <- monthly_funding
        revenue <- monthly_revenue
        expenses <- monthly_expenses
        
        for (j in seq_len(months)) {
          
          # Calculate the monthly cash balance
          cash <- cash + funding + revenue - expenses
          
          cash_paths[i, j] <- cash
          
          # Update financial variables for the next month
          if (j < months) {
            
            funding_change <- max(
              rnorm(1, mean = funding_rate,
                    sd = funding_volatility),
              -0.99
            )
            
            revenue_change <- max(
              rnorm(1, mean = revenue_rate,
                    sd = revenue_volatility),
              -0.99
            )
            
            expense_change <- max(
              rnorm(1, mean = inflation_rate,
                    sd = expense_volatility),
              -0.99
            )
            
            funding <- funding * (1 + funding_change)
            
            revenue <- revenue * (1 + revenue_change)
            
            expenses <- expenses * (1 + expense_change)
          }
        }
      }
      
      # Determine whether each simulation remains operational
      operational <- apply(
        cash_paths >= minimum_cash,
        1,
        all
      )
      
      # Summarize simulation results
      results <- data.frame(
        simulation = seq_len(simulations),
        ending_cash = cash_paths[, months],
        minimum_cash_balance = apply(cash_paths, 1, min),
        remained_operational = operational
      )
      
      # Return the results
      return(list(
        probability_operational = mean(operational),
        probability_failure = mean(!operational),
        average_ending_cash = mean(results$ending_cash),
        median_ending_cash = median(results$ending_cash),
        results = results,
        cash_paths = cash_paths,
        assumptions = list(
          months = months,
          simulations = simulations,
          annual_funding_change = annual_funding_change,
          annual_revenue_growth = annual_revenue_growth,
          annual_inflation = annual_inflation,
          funding_volatility = funding_volatility,
          revenue_volatility = revenue_volatility,
          expense_volatility = expense_volatility,
          minimum_cash = minimum_cash
        )
      ))
    }
    
