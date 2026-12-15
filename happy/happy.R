
data_2020 <- read.csv("2020.csv")
data_2021 <- read.csv("2021.csv")
data_2022 <- read.csv("2022.csv")
data_2023 <- read.csv("2023.csv")
data_2024 <- read.csv("2024.csv")

country <- readline("Country: ")

for (year in 2020:2024) {
  data <- read.csv(paste0(year, ".csv"))
  
  if (country %in% data$country) {
    data$score <- apply(data[, -1], MARGIN = 1, FUN = sum)
    score <- round(data$score[data$country == country], 2)
    cat(paste0(country, " (", year, "): ", score, "\n"))
  } else {
    cat(paste0(country, " (", year, "): unavailable\n"))
  }
}
