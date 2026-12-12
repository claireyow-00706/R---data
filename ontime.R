bus <- read_csv("bus.csv")
rail <- read.csv("rail.csv")

#rbind combines the bus and rail csv by stacking them on top of each other
#renaming it as services ie the new data frame with both data frames combined
services <- rbind(bus,rail)

#creates a column named reliability in services data frame
services$reliability <- services$numerator / services$denominator

#prompts users to enter their route preferences
#prompt as : Routes: 
route_preferences <- readline("Routes: ")


route_colours <- unique(services$route)
print(route_colours <- unique(services$route))

#subset:subset(which table to filter, which rows to keep)
# Filter 'services' to keep ONLY rows where the route matches what the user typed
# AND (&) the time period in the 'peak' column is "PEAK".
peak_data <- subset(services, route == route_preferences & peak == "PEAK")
#Collects only the rows for that route during rush hour (peak == "PEAK") 
#so you can calculate the peak average.


# Filter 'services' again to keep ONLY rows where the route matches what the user typed
# AND (&) the time period in the 'peak' column is "OFF_PEAK".
off_peak_data <- subset(services, route == route_preferences & peak == "OFF_PEAK")
#Collects only the rows for that route during quieter hours (peak == "OFF_PEAK") 
#so you can calculate the off-peak average

#subsets are required because we also need the sub tables to find averages for each
#data from peak_reliability depends on the data in reliability column found in peak_data subset
peak_reliability <- round(mean(peak_data$reliability) * 100)
off_peak_reliability <- round(mean(off_peak_data$reliability) * 100)




# Check if the user's chosen route actually exists in the 'route' column of services.
# If it is found (%in% returns TRUE), run the code inside the first { } block.
# Otherwise (else), skip the math and tell the user to enter a valid route.
if(route_preferences %in% services$route) {
  peak_data <- subset(services, route == route_preferences & peak == "PEAK")
  off_peak_data <- subset(services, route == route_preferences & peak == "OFF_PEAK")
  cat("On time",peak_reliability,"% of the time during peak hours.\n",sep = "")
  cat("on time",off_peak_reliability, "% of the time during off-peak hours.\n", sep = '')
} else {
  cat("Enter a valid route.\n")
}



# the else{ 
#cat("Enter a valid route.\n")
#}
#Runs only when the user's input does not match any route in services$route


