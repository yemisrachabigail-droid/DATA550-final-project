library(tidyverse)
library(knitr)

# Load cleaned data
brfss_clean <- readRDS("output/brfss_clean.rds")

# Create summary table
health_table <- brfss_clean %>%
  count(physical_activity, health_status) %>%
  group_by(physical_activity) %>%
  mutate(percent = round(n / sum(n) * 100, 1)) %>%
  ungroup()

# Save table
saveRDS(health_table, "output/table1.rds")

# Display table
print(health_table)
