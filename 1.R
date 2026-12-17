library(tidyverse)

zelda <- read_csv("zelda.csv")


#separate_wider_delim -> looks at "release" column, separates by delim "-" 
#separates into column names "year" and "system"
#mutate(year = as.integer(year)) -> converting the year from plain text to integer for numerical sorting
#pivot_wider is to add new columns from exisiting data
#names_from = role -> look under role column, turns each Unique value into a new column header
#values_from = names -> looks under names column and fills the newly created columns with data from it
#rename_with(tolower) -> converts the newly created column headers to lower case

  zelda |>
    separate_wider_delim(release, delim = " - ", names = c("year", "system")) |>
  mutate(year = as.integer(year)) |>
  pivot_wider(
    names_from = role,
    values_from = names
  ) |>
  rename_with(tolower)
  
  
  
  
  
  
#renames as zelda_updated and will use this as reference for the rest of the code
zelda_updated <- zelda |>
  separate_wider_delim(release, delim = " - ", names = c("year", "system")) |>
  mutate(year = as.integer(year)) |>
  pivot_wider(
    names_from = role,
    values_from = names
  ) |>
  rename_with(tolower)



#groups the zelda_updated data frame by year
#under each group, summarize it according to the releases, specifically, count the no of releases in each year
#arrange within each group, according to the no of releases in descending order 
 zelda_updated |>
  group_by(year) |>
  summarize(releases = n()) |>
  arrange(desc(releases)) 


 #group data by title
 #filter each group (title) for the earliest release (min(year))
 # arrange within each group according to: year chronologically,title alphabetically, system alphabetically
 zelda_updated |>
  group_by(title) |>
  filter(year == min(year)) |>
  ungroup() |>
arrange(year, title, system) 

 
 
 #filter the data frame by creating a subset that looks at the text string under "producer" looks for the patter "Shigeri Miyamoto"
 #filter such that it only shows the data with earliest release 
 zelda_updated |>
   filter(str_detect(producers, "Shigeru Miyamoto")) |>
   group_by(title) |>
   filter(year == min(year)) |>
   ungroup() |>
 arrange(year, title, system)

 
 zelda_updated |>
   filter(str_detect(producers, ",")) |>
   group_by(title) |>
   filter(year == min(year)) |>
   ungroup() |>
   arrange(year, title, system)



