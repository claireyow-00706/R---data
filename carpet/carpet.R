   

visitors <- read.csv("visitors.csv")
year <- suppressWarnings(as.integer(readline("Year: ")))




calculate_growth_rate <- function(years,visitors) {
  n <- length(years)
  (visitors[n] - visitors[1])/abs(years[n]-years[1])
}

predict_visitors <- function(years, visitors, year) { #years is list of past years, year is target year in the future
  n <- length(years) # counts how many years are there in between
  growth_rate <- calculate_growth_rate(years, visitors)
  visitors[n] + (growth_rate * (year - years[n])) #year refers to target year in future, years[n] refers to the latest year under the list of years provided
} #visitor[n] is the last recorded visitor count ie latest data

#using the predict_visitors function above, feed it actual inputs from each column and target year and storing that value as predicted visitors
predicted_visitors <- predict_visitors(visitors$year, visitors$visitors, year)
cat(paste0(predicted_visitors, "million visitors\n")) #pastes the value in predicted visitors to millions visitors e.g., 23 million visitors, cat is used on the outside for clean output without [1] before output
