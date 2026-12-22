# Script 08: Data Dictionary

# Load the packages required to create and export the dictionary
library(tidyverse)
library(here)

# Create a data dictionary describing the retained variables
data_dictionary <- tibble(
  variable = c(
    "id",
    "region_id",
    "region_name",
    "region_parent_name",
    "region_parent_parent_id",
    "region_parent_parent_name",
    "room_type",
    "accommodates",
    "bedrooms",
    "price",
    "last_scraped"
  ),
  data_type = c(
    "Character",
    "Numeric",
    "Character",
    "Character",
    "Character",
    "Character",
    "Character",
    "Numeric",
    "Numeric",
    "Numeric",
    "Date"
  ),
  description = c(
    "Unique Airbnb listing identifier",
    "Local Electoral Area identifier",
    "Local Electoral Area name",
    "Local authority name",
    "NUTS 3 region identifier",
    "NUTS 3 region name",
    "Accommodation category",
    "Maximum number of guests",
    "Number of bedrooms",
    "Advertised nightly accommodation price in EUR",
    "Date the listing was collected"
  ),
  analytical_use = c(
    "Uniqueness validation",
    "Geographical identification",
    "Local geographical context",
    "Local authority context",
    "Regional identification",
    "Primary geographical grouping",
    "Accommodation type comparison",
    "Capacity and price analysis",
    "Additional property context",
    "Primary KPI calculation",
    "Dataset collection context"
  )
)

# Display the data dictionary
print(data_dictionary, n = Inf, width = Inf)

# Validate that all cleaned variables are documented
stopifnot(
  setequal(data_dictionary$variable, names(listings_clean))
)

# Save the data dictionary
write_csv(
  data_dictionary,
  here("logs", "data_dictionary.csv")
)