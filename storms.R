
#tibble = tidyverse creation one that is similr to a data frame but more specialised
# 20778 * 13 = size of data frame, 13 columns of data to work with. 




#lets us determine which columns we want and which ones we dont
#dyplyr:: select() -> i want to use the select function that is part of the dyplyr package
#select(dataframe, vector of columns i want or dont want) if want to remove then its -c() or !c() if want to keep then just c()
#creates an updated data frame with specifications that ive implemented ie column removal 

dplyr::select(
  storms, 
  !c(lat, long, pressure, tropicalstorm_force_diameter,hurricane_force_diameter)
     )


#alternative if dont want to write such long column names
# use ends_with("diameter") such that it removes every column name that ends with diameter
#creates an updated data frame with specifications that ive implemented ie column removal 

dplyr::select(
  storms, 
  !c(lat, long, pressure, ends_with("diameter"))
)



#to isolate certain rows use filter() -> similar to using subset in base R
#similarly, use dplyr:: because we are using a filter function that is part of the dplyr package
# FIRST, select the data frame ie the updated data frame we created by removing columns in earlier code
dplyr::filter(
  dplyr::select(
    storms, 
    !c(lat, long, pressure, ends_with("diameter"))
  ),
  status == "hurricane" # we are isolating rows under the status column that only includes "hurricane", ignoring the rest
)



#use pipe operators to make code easier to read from left to right as opposed to inside out
#prints the same result as the above code, just easier to read
#pipe operator "|>" -> chaining / joining codes together 

storms |> #storms is "piped" to the select function, such that R knows that storms is the data frame that we are referring to 
  select(!c(lat, long, pressure, ends_with("diameter"))) |> #piping updated data set with columns removed to the filter function
  filter(status == "hurricane") #filter function, filters our updated data set to only show rows whose status is "hurricane" 



#introduced "arrange()" to arrange rows of the filtered updated data set
#similarly used the pipe operator "|>" to chain the previous code to arrange() 

storms |> #storms is "piped" to the select function, such that R knows that storms is the data frame that we are referring to 
  select(!c(lat, long, pressure, ends_with("diameter"))) |> #piping updated data set with columns removed to the filter function
  filter(status == "hurricane") |> #filter function, filters our updated data set to only show rows whose status is "hurricane" 
  arrange(desc(wind)) #piped the filtered updated data set to arrange(), arranging rows according to the "wind" column in descending order




#arranging the filtered updated data set not only by values under "wind" column but also the "name" column in alphabetical order (A-Z)
#if i want reverse alphabetical order ie (Z-A) then use desc(name)

storms |> #storms is "piped" to the select function, such that R knows that storms is the data frame that we are referring to 
  select(!c(lat, long, pressure, ends_with("diameter"))) |> #piping updated data set with columns removed to the filter function
  filter(status == "hurricane") |> #filter function, filters our updated data set to only show rows whose status is "hurricane" 
  arrange(desc(wind),name) #piped the filtered updated data set to arrange(), arranging rows according to the "wind" column in descending order





#introduced distinct() piped to the above code 
# .keep_all = TRUE -> keeps the rest of the columns

storms |> #storms is "piped" to the select function, such that R knows that storms is the data frame that we are referring to 
  select(!c(lat, long, pressure, ends_with("diameter"))) |> #piping updated data set with columns removed to the filter function
  filter(status == "hurricane") |> #filter function, filters our updated data set to only show rows whose status is "hurricane" 
  arrange(desc(wind)) |> #piped the filtered updated data set to arrange(), arranging rows according to the "wind" column in descending order
  distinct(name,year, .keep_all = TRUE) #pipes the arranged filtered data set to distinct(), to retrieve only distinct names with distinct years





#renames the updated version as "hurricane"

hurricanes <- storms |> #storms is "piped" to the select function, such that R knows that storms is the data frame that we are referring to 
  select(!c(lat, long, pressure, ends_with("diameter"))) |> #piping updated data set with columns removed to the filter function
  filter(status == "hurricane") |> #filter function, filters our updated data set to only show rows whose status is "hurricane" 
  arrange(desc(wind)) #piped the filtered updated data set to arrange(), arranging rows according to the "wind" column in descending order
  distinct(name, year, .keep_all = TRUE)

  
#pipes the lable "hurricanes" to select() to only show the specific columns from the filtered updated version of the data frame above
  #then pipe that to write.csv to write and save the updated data as a csv, and remove row names
hurricanes |>
  select(c(year, name, wind)) |>
  write.csv("hurricanes.csv", row.names = FALSE)

  



