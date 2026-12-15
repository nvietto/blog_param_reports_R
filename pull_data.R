# Create some crime long data for the demo using Matt Ashby's data package

# Load Packages -----------------------------------------------------------


pacman::p_load(crimedata, tidyverse, skimr)




# Wrangle Data ------------------------------------------------------------

set.seed(123)
crime_data <- get_crime_data(
  cities = "Detroit",
  years = 2019:2022,
  type = "sample",
  quiet = TRUE
)

clean_crime_data <- crime_data |>
  select(offense_group, date_single) |>
  filter(offense_group %in% c("assault offenses", "larceny/theft offenses", "motor vehicle theft", "weapon law violations")) |>
  mutate(year = year(date_single)) |>
  count(year, offense_group)

# keeping it simple took top three offense groups from 2019-2022 in Detroit

write_csv(clean_crime_data, file = "data.csv")