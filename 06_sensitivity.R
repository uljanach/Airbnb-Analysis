# Script 06: Sensitivity Analysis

# Load the packages required for analysis and visualisation
library(tidyverse)
library(here)

# Create an alternative dataset excluding potential outliers.
# Use the upper IQR threshold calculated during EDA.
listings_no_outliers <- listings_clean |>
  filter(price <= upper_limit)

# Display the number of listings remaining after removing outliers
print(nrow(listings_no_outliers))

# Calculate the number of listings removed
print(nrow(listings_clean) - nrow(listings_no_outliers))

# Calculate regional median prices without potential outliers
regional_no_outliers <- listings_no_outliers |>
  group_by(region_parent_parent_name) |>
  summarise(
    listings_without_outliers = n(),
    median_without_outliers = median(price),
    .groups = "drop"
  )

# Join the original and alternative regional results.
# This allows us to compare the effect of removing outliers.
sensitivity_results <- regional_summary |>
  select(
    region_parent_parent_name,
    listing_count,
    median_price
  ) |>
  left_join(
    regional_no_outliers,
    by = "region_parent_parent_name"
  )

# Calculate the absolute and percentage change in median prices
sensitivity_results <- sensitivity_results |>
  mutate(
    price_change = round(
      median_without_outliers - median_price, 2
    ),
    percentage_change = round(
      price_change / median_price * 100, 2
    )
  )

# Display the sensitivity analysis results
print(sensitivity_results, width = Inf)

# Save the results for the presentation and report
write_csv(
  sensitivity_results,
  here("outputs", "sensitivity_results.csv")
)

# Restructure the results for visual comparison
sensitivity_plot_data <- sensitivity_results |>
  select(
    region_parent_parent_name,
    median_price,
    median_without_outliers
  ) |>
  pivot_longer(
    cols = c(median_price, median_without_outliers),
    names_to = "method",
    values_to = "price"
  )

# Replace variable names with readable chart labels
sensitivity_plot_data <- sensitivity_plot_data |>
  mutate(
    method = recode(
      method,
      median_price = "Original dataset",
      median_without_outliers = "Without outliers"
    )
  )

# Create a chart comparing the original and alternative medians
sensitivity_plot <- ggplot(
  sensitivity_plot_data,
  aes(
    x = region_parent_parent_name,
    y = price,
    fill = method
  )
) +
  geom_col(position = "dodge") +
  coord_flip() +
  labs(
    title = "Effect of Removing Potential Outliers",
    x = "Region",
    y = "Median nightly price (€)",
    fill = "Dataset"
  ) +
  theme_minimal()

# Display the sensitivity analysis chart
print(sensitivity_plot)

# Save the chart for the presentation and report
ggsave(
  here("outputs", "sensitivity_analysis.png"),
  plot = sensitivity_plot,
  width = 9,
  height = 5,
  dpi = 300
)

# Set an alternative minimum sample size
alternative_min_listings <- 100

# Apply the alternative threshold to the room type comparisons
alternative_room_summary <- room_summary |>
  filter(listing_count >= alternative_min_listings)

# Compare the number of eligible groups under both thresholds
threshold_results <- tibble(
  minimum_listings = c(
    min_listings,
    alternative_min_listings
  ),
  eligible_groups = c(
    nrow(room_summary),
    nrow(alternative_room_summary)
  )
)

# Display the effect of changing the minimum sample size
print(threshold_results)

# Save the sample size sensitivity results
write_csv(
  threshold_results,
  here("outputs", "threshold_sensitivity.csv")
)