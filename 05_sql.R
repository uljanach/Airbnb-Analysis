# Script 05: SQL Analysis

# Load the packages required for SQL and data handling
library(DBI)
library(RSQLite)
library(tidyverse)
library(here)

# Create a temporary SQLite database in memory
con <- dbConnect(SQLite(), ":memory:")

# Copy the cleaned Airbnb dataset into the database
dbWriteTable(
  con,
  "listings",
  listings_clean,
  overwrite = TRUE
)

# An SQL query to calculate regional summary statistics.
# Group by region and accommodation type to compare similar listings.
# Exclude groups below the minimum sample size.

sql_query <- paste0(
  "SELECT
      region_parent_parent_name AS region,
      room_type,
      COUNT(*) AS listing_count,
      ROUND(AVG(price), 2) AS mean_price,
      MIN(price) AS minimum_price,
      MAX(price) AS maximum_price
   FROM listings
   GROUP BY region_parent_parent_name, room_type
   HAVING COUNT(*) >= ", min_listings, "
   ORDER BY region, room_type;"
)

# Save the SQL query in a separate file
writeLines(
  sql_query,
  here("sql", "regional_summary.sql")
)

# Execute the SQL query and store the results
sql_results <- dbGetQuery(con, sql_query)

# Display the SQL results
print(sql_results)

# Save the SQL results for the technical report
write_csv(
  sql_results,
  here("outputs", "sql_results.csv")
)

# Validate that all groups meet the minimum sample size
stopifnot(all(sql_results$listing_count >= min_listings))

# Close the database connection
dbDisconnect(con)