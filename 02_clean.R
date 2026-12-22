# Script 2: Data Cleaning


# Load the packages required for data cleaning
library(tidyverse)
library(here)

# Record the original number of listings before cleaning
original_rows <- nrow(listings)

# Select the variables relevant to the research questions.
# Remove unnecessary variables and personal host information.
# Retain geographical information at LEA, council and NUTS 3 levels.

listings_clean <- listings |>
  select(
    id,
    region_id,
    region_name,
    region_parent_name,
    region_parent_parent_id,
    region_parent_parent_name,
    room_type,
    accommodates,
    bedrooms,
    price,
    last_scraped
  )

# Check that selecting columns has not removed any rows
stopifnot(nrow(listings_clean) == original_rows)

# Check the number of retained variables
ncol(listings_clean)

# Convert price from character to numeric.
# parse_number removes currency symbols and commas.
listings_clean <- listings_clean |>
  mutate(price = parse_number(price))

# Validate that price is now a numeric variable
stopifnot(is.numeric(listings_clean$price))

# Count missing prices before removing them
missing_prices <- sum(is.na(listings_clean$price))

# Calculate the percentage of listings with missing prices
missing_percentage <- missing_prices / original_rows * 100

# Display the missing price count and percentage
missing_prices
missing_percentage

# Remove listings without a recorded price.
# Missing prices cannot be used to calculate the median price.
listings_clean <- listings_clean |>
  filter(!is.na(price))

# Validate that no missing prices remain
stopifnot(!any(is.na(listings_clean$price)))

# Check for zero or negative prices before removing them
invalid_prices <- sum(listings_clean$price <= 0)

# Display the number of invalid prices
invalid_prices

# Remove zero and negative prices because they are not
# valid advertised nightly accommodation prices.
listings_clean <- listings_clean |>
  filter(price > 0)

# Validate that all remaining prices are positive
stopifnot(all(listings_clean$price > 0))

# Check for invalid accommodation capacity values
invalid_capacity <- sum(
  is.na(listings_clean$accommodates) |
    listings_clean$accommodates <= 0
)

# Display the number of invalid capacity values
invalid_capacity

# Remove listings with missing or invalid guest capacity
listings_clean <- listings_clean |>
  filter(!is.na(accommodates), accommodates > 0)

# Validate that all remaining capacity values are positive
stopifnot(all(listings_clean$accommodates > 0))

# Check that listing IDs remain unique
stopifnot(!anyDuplicated(listings_clean$id))

# Check that regional information is complete
stopifnot(!any(is.na(listings_clean$region_id)))
stopifnot(!any(is.na(listings_clean$region_name)))

# Check that accommodation type is complete
stopifnot(!any(is.na(listings_clean$room_type)))

# Inspect the distribution of cleaned prices.
# Unusually high prices will be investigated during EDA.
summary(listings_clean$price)

# Inspect the distribution of accommodation capacity
summary(listings_clean$accommodates)

# Display the final number of rows and columns
dim(listings_clean)

# Calculate the total number of removed listings
removed_rows <- original_rows - nrow(listings_clean)

# Display the total number of removed listings
removed_rows

# Save the cleaned dataset for subsequent analysis
write_csv(
  listings_clean,
  here("data", "processed", "listings_clean.csv")
)