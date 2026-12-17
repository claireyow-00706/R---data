library(dplyr)

air <- read.csv("air.csv")


air |>
  dplyr::select(c(
    state = State,
    county = 'State-County',
    pollutant = 'POLLUTANT',
    emissions = 'Emissions (Tons)',
    level_1 = 'SCC LEVEL 1',
    level_2 = 'SCC LEVEL 2',
    level_3 = 'SCC LEVEL 3',
    level_4 = 'SCC LEVEL 4'
  ))

updated_air <- air |>
  dplyr::select(c(
    state = State,
    county = 'State-County',
    pollutant = 'POLLUTANT',
    emissions = 'Emissions (Tons)',
    level_1 = 'SCC LEVEL 1',
    level_2 = 'SCC LEVEL 2',
    level_3 = 'SCC LEVEL 3',
    level_4 = 'SCC LEVEL 4'
  ))

updated_air |> 
  arrange(desc(emissions))



updated_air |>
  filter(county == "OR - Clackamas") |>
  arrange(desc(emissions))

updated_air |>
  group_by(county) |>
  arrange(desc(emissions)) |>
  slice_head()


updated_air |>
  group_by(pollutant) |>
  summarize(emissions = sum(emissions)) |>
  ungroup() |>
  arrange(desc(emissions))

updated_air |>
  group_by(level_1, pollutant) |>
  summarize(emissions = sum(emissions)) |>
  ungroup() |>
  rename(source = level_1) |>
  arrange(source, pollutant)
