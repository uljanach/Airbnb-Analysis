# Script 3: Exploratory Data Analysis

# Load the packages required for analysis and visualisation
library(tidyverse)
library(here)

# Check the geographical regions available in the dataset
print(unique(listings$region_parent_parent_name))

# Check the currency recorded in the original price column
print(head(listings$price, 10))

# Extract the currency from the original price quotations
currency <- str_match(
  listings$price_quote_raw,
  '"currency"\\s*:\\s*"([^"]+)"'
)[, 2]

# Count the number of listings recorded in each currency
print(table(currency, useNA = "ifany"))

# Convert the original advertised prices to numeric values
parsed_prices <- parse_number(listings$price)

# Identify listings where both price variables are available
valid_quotes <- !is.na(parsed_prices) &
  !is.na(listings$price_quote_price_per_night)

# Calculate how many listings have both price variables
print(sum(valid_quotes))

# Calculate the percentage of matching advertised and quoted prices
matching_prices <- mean(
  abs(
    parsed_prices[valid_quotes] -
      listings$price_quote_price_per_night[valid_quotes]
  ) < 0.01
) * 100

print(matching_prices)


# Investigate missing prices by geographical region.
# Use the original dataset because missing prices have already
# been removed from the cleaned dataset.

missing_by_region <- listings |>
  group_by(region_parent_parent_name) |>
  summarise(
    total_listings = n(),
    missing_prices = sum(is.na(price)),
    missing_percentage = round(mean(is.na(price)) * 100, 2),
    .groups = "drop"
  ) |>
  arrange(desc(missing_percentage))

# Display missing price percentages by region
print(missing_by_region)

# Save the regional missing price results
write_csv(
  missing_by_region,
  here("outputs", "missing_by_region.csv")
)


# Investigate whether missing prices are concentrated
# within particular accommodation types.

missing_by_room <- listings |>
  group_by(room_type) |>
  summarise(
    total_listings = n(),
    missing_prices = sum(is.na(price)),
    missing_percentage = round(mean(is.na(price)) * 100, 2),
    .groups = "drop"
  ) |>
  arrange(desc(missing_percentage))

# Display missing price percentages by accommodation type
print(missing_by_room)

# Save the accommodation type missing price results
write_csv(
  missing_by_room,
  here("outputs", "missing_by_room.csv")
)


# Calculate descriptive statistics for advertised nightly prices
price_summary <- listings_clean |>
  summarise(
    total_listings = n(),
    minimum = min(price),
    mean_price = mean(price),
    median_price = median(price),
    maximum = max(price),
    standard_deviation = sd(price),
    first_quartile = quantile(price, 0.25),
    third_quartile = quantile(price, 0.75)
  )

# Display the descriptive statistics
print(price_summary)

# Save the descriptive statistics
write_csv(
  price_summary,
  here("outputs", "price_summary.csv")
)


# Calculate the upper outlier threshold using the IQR method
Q1 <- quantile(listings_clean$price, 0.25)
Q3 <- quantile(listings_clean$price, 0.75)

price_IQR <- IQR(listings_clean$price)

upper_limit <- Q3 + 1.5 * price_IQR

# Display the calculated outlier threshold
print(upper_limit)

# Count listings above the upper outlier threshold
outlier_count <- sum(listings_clean$price > upper_limit)

print(outlier_count)

# Calculate the percentage of potential outliers
print(outlier_count / nrow(listings_clean) * 100)


# Create a histogram of advertised nightly prices.
# Use a logarithmic scale because prices contain extreme values.

price_plot <- ggplot(listings_clean, aes(x = price)) +
  geom_histogram(
    bins = 40,
    fill = "steelblue",
    colour = "white"
  ) +
  scale_x_log10() +
  labs(
    title = "Distribution of Airbnb Nightly Prices",
    x = "Advertised nightly price (log scale)",
    y = "Number of listings"
  ) +
  theme_minimal()

# Display the price distribution
print(price_plot)

# Save the histogram for the presentation and report
ggsave(
  here("outputs", "price_distribution.png"),
  plot = price_plot,
  width = 8,
  height = 5,
  dpi = 300
)


# Create a bar chart showing missing prices by region
missing_plot <- ggplot(
  missing_by_region,
  aes(
    x = reorder(region_parent_parent_name, missing_percentage),
    y = missing_percentage
  )
) +
  geom_col(fill = "steelblue") +
  coord_flip() +
  labs(
    title = "Missing Airbnb Prices by Region",
    x = "Region",
    y = "Missing prices (%)"
  ) +
  theme_minimal()

# Display the missing price chart
print(missing_plot)

# Save the chart for the presentation and report
ggsave(
  here("outputs", "missing_prices_by_region.png"),
  plot = missing_plot,
  width = 8,
  height = 5,
  dpi = 300
)