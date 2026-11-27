library(tidyverse)

atus_tidy <- read_csv("data/atussum-0325/atussum_0325.dat",
  col_types = cols(
    TUCASEID = col_factor(),
    TUYEAR = col_factor(),
    TESEX = col_factor(levels = c("1", "2")), # 1 = M, 2 = F
    TEAGE = col_integer()
),
col_select = c(
  ID = TUCASEID, 
    YEAR = TUYEAR, 
    SEX = TESEX, 
    AGE = TEAGE, 
    starts_with("t", ignore.case = F))
)

atus_tidy <- atus_tidy |> 
  pivot_longer(
    cols = starts_with("t"),
    names_to = "ACTCODE",
    values_to = "MINSPENT"
  )


write_rds(atus_tidy, "data/atus_tidy.rds")

