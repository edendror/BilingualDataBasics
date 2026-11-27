library(tidyverse)

atus_tidy <- read_rds("data/atus_tidy.rds")

atus_sleeping <- atus_tidy |> 
  filter(ACTCODE == "t010101") |> 
  group_by(YEAR, SEX) |> 
  summarise(
    mean_mn = mean(MINSPENT)) |> 
  ungroup()


atus_tidy_wide <- atus_tidy |> 
  filter(ACTCODE %in% c("t010101", "t050101")) |> 
  pivot_wider(
    names_from = "ACTCODE",
    values_from = "MINSPENT"
  )


cor.test(atus_tidy_wide$t010101, atus_tidy_wide$t050101)
