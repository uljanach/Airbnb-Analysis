
# Data Analytics Mini Project
# Airbnb Accommodation Prices Across Ireland
# Script 1: Data Import


# Load the packages required for data import and inspection
library(tidyverse)
library(here)

# Import the original Airbnb dataset using a relative file path.
# Import listing IDs as character values to preserve their accuracy.
listings <- read_csv(
  here("data", "raw", "listings.csv"),
  col_types = cols(id = col_character()),
  show_col_types = FALSE
)

# Display the number of rows and columns
dim(listings)

# Inspect the variables and their data types
glimpse(listings)

# Display the names of all variables
names(listings)

# Identify missing values in each variable
colSums(is.na(listings))

# Check for duplicate listing IDs
sum(duplicated(listings$id))

# Count listings by accommodation type
table(listings$room_type)

# Inspect the geographical regions
unique(listings$region_name)

# Validate that the dataset meets the minimum size requirements
stopifnot(nrow(listings) >= 2000)
stopifnot(ncol(listings) >= 8)