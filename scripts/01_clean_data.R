library(tidyverse)

# Load BRFSS data
brfss <- read_csv("data/brfss2024_project.csv")

# Clean and recode variables
brfss_clean <- brfss %>%
  filter(
    EXERANY2 %in% c(1, 2),
    GENHLTH %in% c(1, 2, 3, 4, 5)
  ) %>%
  mutate(
    physical_activity = case_when(
      EXERANY2 == 1 ~ "Yes",
      EXERANY2 == 2 ~ "No"
    ),
    health_status = case_when(
      GENHLTH == 1 ~ "Excellent",
      GENHLTH == 2 ~ "Very Good",
      GENHLTH == 3 ~ "Good",
      GENHLTH == 4 ~ "Fair",
      GENHLTH == 5 ~ "Poor"
    ),
    health_status = factor(
      health_status,
      levels = c("Excellent", "Very Good",
                 "Good", "Fair", "Poor")
    )
  )

# Save cleaned data
saveRDS(brfss_clean, "output/brfss_clean.rds")
