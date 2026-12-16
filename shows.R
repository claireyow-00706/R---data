
shows <- read.csv("shows.csv")



#trimming white space around character string front and back to ensure everything is uniform 
# under the shows data set, isolate show column, apply the str_trim function
shows$show <- str_trim(shows$show)



#shoes data frame is piped to group_by
#group by show, ie group by the unique show names
#the grouped data is piped to summarize
#summarizing the grouped data by votes, specifically, counting the number or votes for each show
#arrange the data in descending order of votes ie from largest to smallest number of votes

shows |> 
  group_by(show) |> 
  summarize(votes = n()) |>
  ungroup() |> #in this case, the ungroup() is just a safety habit
  arrange(desc(votes))



#str_squish 
#first, pipe the show column of the shows data set: shows$show to str_trim
#str_trim will trim the spaces front and back of the text string in that column
#then pipe the trimmed data onto str_squish to collapse empty spaces between text not just front and back
#str_to_title : fizes capitalisation issues

shows$show <- shows$show |> #pipe it this way so dont need to type str_trim(shows$show) can just do () 
  str_trim() |>
  str_squish() |>
  str_to_title()



#this is similar to grepl in base R, searches for everything with the same pattern
#using str_detect for the show column under shows data set, and detecting "Avatar"
#returns TRUE if value under show column matches Avatar and returns FALSE everywhere else
str_detect(shows$show,"Avatar")

shows$show[str_detect(shows$show,"Avatar")] <- "Avatar: The Last Airbender"
#[ ] will subset the show column of the shows data set 
#subset represents all shows with Avatar and renames all of it into ONE standardised name 










