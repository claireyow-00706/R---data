students <- read.csv("students.csv")

View(students)






#value column has different TYPES of data
#need to tidy data 
#use tidyr package to tidy data
#"attribute"column has values that should itself be column names instead of a value
#pivot_wider can help with this issue










#unstacking the "students" data frame <- ojective is to TIDY data 
#by using student as id, creating a unique row for each student, identify student by data in that row
#create brand new columns by getting names from the attribute column, each unique word in that column becomes a column header
# get values from the value column and match with the new column headers to see where each value under the value column will go
# ie under values column, the "statistics" value will match with "major" column header that was newly created because it was a unique value from the attribute column

pivot_wider( #unstacking the students data frame
  students, 
  id_cols = student, # to uniquely identify each row in the data set -> sets one row for each student
  names_from = attribute, # get the names of new columns from the attribute column and each unique word in the column becomes a new column header
  values_from = value # fill the brand new columns with values in the value column, matching to each new column
)

#save the pivoted table as students
students <- pivot_wider( #unstacking the students data frame
  students, 
  id_cols = student, # to uniquely identify each row in the data set -> sets one row for each student
  names_from = attribute, # get the names of new columns from the attribute column and each unique word in the column becomes a new column header
  values_from = value # fill the brand new columns with values in the value column, matching to each new column
)


#saving the GPA column in students data frame as a numeric value 
students$GPA <- as.numeric(students$GPA)


#taking the new tided studetns table, pipe to group_by
#group the tidied data by major
#under each group, summarize data in each group by GPA, calc mean GPA
#use pipe operator |> to chain the codes together creating a pipeline
students |>
  group_by(major) |> 
  summarize(GPA = mean(GPA))





