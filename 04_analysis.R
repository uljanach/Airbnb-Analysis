# Script 04: Main Analysis

# Load the packages required for analysis and visualisation
library(tidyverse)
library(here)

# Set the minimum number of listings required for a comparison.
# This reduces the influence of very small sample sizes.
min_listings <- 30

# Check that the cleaned dataset contains regional information
stopifnot(!any(is.na(listings_clean$region_parent_parent_name)))

# Calculate the median advertised nightly price for each region.
# Include listing counts to show the sample size behind each result.
regional_summary <- listings_clean |>
  group_by(region_parent_parent_name) |>
  summarise(
    listing_count = n(),
    median_price = median(price),
    mean_price = mean(price),
    .groups = "drop"
  ) |>
  filter(listing_count >= min_listings) |>
  arrange(desc(median_price))

# Display the regional pricing results
print(regional_summary)

# Save the regional pricing results
write_csv(
  regional_summary,
  here("outputs", "regional_summary.csv")
)

# Create a bar chart comparing median nightly prices by region
regional_plot <- ggplot(
  regional_summary,
  aes(
    x = reorder(region_parent_parent_name, median_price),
    y = median_price
  )
) +
  geom_col(fill = "steelblue") +
  geom_text(
    aes(label = paste0("€", round(median_price, 2))),
    hjust = -0.1
  ) +
  coord_flip() +
  scale_y_continuous(
    expand = expansion(mult = c(0, 0.2))
  ) +
  labs(
    title = "Median Airbnb Nightly Price by Region",
    x = "Region",
    y = "Median nightly price (€)"
  ) +
  theme_minimal()

# Display the regional pricing chart
print(regional_plot)

# Save the regional pricing chart
ggsave(
  here("outputs", "regional_prices.png"),
  plot = regional_plot,
  width = 8,
  height = 5,
  dpi = 300
)


# Retain entire properties and private rooms for comparison.
# These are the two accommodation types in the research question.
room_data <- listings_clean |>
  filter(room_type %in% c("Entire home/apt", "Private room"))

# Calculate median prices for each accommodation type within each region.
# Comparing the same room types reduces the effect of differences
# in accommodation composition between regions.
room_summary <- room_data |>
  group_by(region_parent_parent_name, room_type) |>
  summarise(
    listing_count = n(),
    median_price = median(price),
    .groups = "drop"
  ) |>
  filter(listing_count >= min_listings) |>
  arrange(region_parent_parent_name, room_type)

# Display regional prices by accommodation type
print(room_summary, n = Inf)

# Save the accommodation type comparison
write_csv(
  room_summary,
  here("outputs", "regional_room_prices.csv")
)

# Create a grouped bar chart comparing accommodation types
room_price_plot <- ggplot(
  room_summary,
  aes(
    x = region_parent_parent_name,
    y = median_price,
    fill = room_type
  )
) +
  geom_col(position = "dodge") +
  coord_flip() +
  labs(
    title = "Regional Airbnb Prices by Accommodation Type",
    x = "Region",
    y = "Median nightly price (€)",
    fill = "Accommodation type"
  ) +
  theme_minimal()

# Display the accommodation type comparison
print(room_price_plot)

# Save the accommodation type comparison chart
ggsave(
  here("outputs", "regional_room_prices.png"),
  plot = room_price_plot,
  width = 9,
  height = 6,
  dpi = 300
)


# Calculate Spearman correlation between capacity and price.
# Spearman correlation is suitable because prices are skewed
# and contain extreme values.
capacity_correlation <- cor(
  listings_clean$accommodates,
  listings_clean$price,
  method = "spearman"
)

# Display the correlation coefficient
print(capacity_correlation)

# Calculate the median nightly price for each guest capacity
capacity_summary <- listings_clean |>
  group_by(accommodates) |>
  summarise(
    listing_count = n(),
    median_price = median(price),
    .groups = "drop"
  ) |>
  filter(listing_count >= min_listings)

# Display the capacity pricing results
print(capacity_summary, n = Inf)

# Save the capacity pricing results
write_csv(
  capacity_summary,
  here("outputs", "capacity_summary.csv")
)

# Create a chart showing median prices by accommodation capacity
capacity_plot <- ggplot(
  capacity_summary,
  aes(x = accommodates, y = median_price)
) +
  geom_line(colour = "steelblue") +
  geom_point(colour = "steelblue", size = 3) +
  scale_x_continuous(breaks = 1:16) +
  labs(
    title = "Median Nightly Price by Guest Capacity",
    x = "Maximum number of guests",
    y = "Median nightly price (€)"
  ) +
  theme_minimal()

# Display the accommodation capacity chart
print(capacity_plot)

# Save the accommodation capacity chart
ggsave(
  here("outputs", "capacity_prices.png"),
  plot = capacity_plot,
  width = 8,
  height = 5,
  dpi = 300
)