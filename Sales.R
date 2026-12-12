Q1 <- read.csv("Q1.csv")
#creates a column named quarter under Q1 table 
Q1$Quarter <- "Q1"
Q2 <- read.csv("Q2.csv")
Q2$quarter <- "Q2"
Q3 <- read.csv("Q3.csv")
Q3$quarter <- "Q3"
Q4 <- read.csv("Q4.csv")
Q4$quarter <- "Q4"


View(Q1)

#combinding the rows of Q1-Q4 stacking the rows from Q1 to Q4 on top of each other
sales <- rbind(Q1,Q2,Q3,Q4)
View(sales)

#isolating sale value column
#if value in sale_amount column >100 then high value, 
#else, regular
ifelse(sales$sale_amount > 100 , "High Value", "Regular")

#creating a column named value for the categories of high value and regular
sales$value <- ifelse(sales$sale_amount > 100 , "High Value", "Regular")

