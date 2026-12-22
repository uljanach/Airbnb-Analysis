# Script 07: Cleaning and Decision Logs

# Load the packages required to create and export tables
library(tidyverse)
library(here)

# Create a log documenting the data cleaning operations
cleaning_log <- tibble(
  operation = c(
    "Import original dataset",
    "Select relevant variables",
    "Convert price to numeric",
    "Remove missing prices",
    "Remove invalid prices",
    "Remove invalid capacity",
    "Check duplicate listing IDs",
    "Final cleaned dataset"
  ),
  rows_removed = c(
    0,
    0,
    0,
    missing_prices,
    invalid_prices,
    invalid_capacity,
    0,
    0
  ),
  explanation = c(
    "Import 32390 listings and 96 variables",
    "Retain 11 relevant variables and exclude host information",
    "Remove currency symbols and convert prices to numeric",
    "Listings without prices cannot contribute to price analysis",
    "Nightly prices must be positive",
    "Guest capacity must be positive",
    "All listing IDs are unique",
    "Retain 25247 valid listings"
  )
)

# Display the cleaning log
print(cleaning_log, width = Inf)

# Save the cleaning log
write_csv(
  cleaning_log,
  here("logs", "cleaning_log.csv")
)

# Create a log documenting the main analytical decisions
decision_log <- tibble(
  decision = c(
    "Use NUTS 3 regions",
    "Identify intended user",
    "Use median as primary KPI",
    "Exclude missing prices",
    "Investigate missing price distribution",
    "Use EUR as currency",
    "Compare accommodation types separately",
    "Minimum sample size of 30",
    "Retain potential outliers",
    "Use Spearman correlation",
    "Test alternative outlier treatment",
    "Test alternative sample size",
    "Use descriptive analysis instead of regression"
  ),
  justification = c(
    "More appropriate regional scale for tourism analysis",
    "Support accommodation price monitoring by Failte Ireland",
    "Extreme prices influence the arithmetic mean",
    "Avoid introducing artificial prices through imputation",
    "Missing prices vary substantially by region and room type",
    "Available currency metadata and matching nightly quotations support EUR",
    "Reduce the influence of different accommodation compositions",
    "Reduce reliance on small groups",
    "High prices may represent genuine accommodation listings",
    "Price distribution is skewed and contains extreme values",
    "Assess whether regional conclusions depend on extreme prices",
    "Check whether increasing the threshold to 100 changes eligible groups",
    "Grouped comparisons address the research questions without unnecessary model complexity"
  )
)

# Display the analytical decision log
print(decision_log, width = Inf)

# Save the analytical decision log
write_csv(
  decision_log,
  here("logs", "decision_log.csv")
)