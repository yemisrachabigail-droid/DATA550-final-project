library(tidyverse)

# Load summary table
health_table <- readRDS("output/table1.rds")

# Create figure
figure1 <- ggplot(
  health_table,
  aes(x = health_status,
      y = percent,
      fill = physical_activity)
) +
  geom_col(position = "dodge") +
  labs(
    title = "Self-Reported Health by Physical Activity",
    x = "Self-Reported Health Status",
    y = "Percentage of Respondents",
    fill = "Physical Activity"
  ) +
  theme_minimal()

# Save figure
ggsave("output/figure1.png",
       plot = figure1,
       width = 8,
       height = 5,
       dpi = 300)

print(figure1)