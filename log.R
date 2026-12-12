books <- read.csv("books.csv") 
View(books)

authors <- read.csv("authors.csv")

unique(books$author)

unique(books$title)


#looks at books data frame, isolates author column and finds the cell that matches author's name
# comma space after that, to include all the other columns so that they can be present in output
# run this to see title, author, topic, year and pages
books[books$author == "Mia Morgan", ]


#multiple conditions
#looks within books data frame, isolates "topic" column set == Music as condition
#& to combine 2 logical tests
# isolate "year" column == 1613 as second condition
books[books$topic == "Music" & books$year == 1613, ]


#multiple conditions
#case where author = Lysandra or (|) Elena because there are 2 given possibilities
# &, because we have a second condition to meet, that is, the year of publish
# comma space, to ensure that the remaining columns are intact in the output
books[(books$author == "Lysandra Silverleaf" | books$author == "Elena Petrova") & books$year == 1775, ]

#multiple conditions 
books[books$topic == "Art" & books$pages >=200 & books$pages <=300 & books$year == 1990 | books$year == 1992 & books$year != 1991, ]


#Introduced to the "grepl" function
#it is a partial string match ie it looks down the title column
#matches anything with "Quantum Mechanics" in it
#so it searches anything with quantum mechanics found inside the title column
#it follows a grepl(pattern,X)
#which translates to grepl("what are you searching for","WHERE you are searching")
books[grepl("Quantum Mechanics",books$title), ]


#looks at authors data frame and isolates hometown column 
#to find the one where author is from zenthia
# type in comma author to keep authoer column intact
Zenthia_authors <- authors[authors$hometown == "Zenthia","author"]


#Introduced %in% --> asks "is this on my list"
#takes every single book in books and checks: 
#"Is this book's author on my zenthia_authors checklist?" 
# it is asking if the input within the authors column in books data frame is inside the Zenthia_author list
#then it marks as true or false and prints out the option that is TRUE as output
# ie only shows books with authors that are from Zenthia
books[
  books$author %in% Zenthia_authors &
    books$topic == "Education" &
    books$year >=1700 &
    books$year <= 1799, 
]











