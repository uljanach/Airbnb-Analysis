# Main script: Reproducible Analysis Pipeline

# Load the package used to locate project files
library(here)

# Run the data import script
source(here("01_import.R"))

# Run the data cleaning and validation script
source(here("02_clean.R"))

# Run the exploratory data analysis script
source(here("03_eda.R"))

# Run the main regional pricing analysis
source(here("04_analysis.R"))

# Run the SQL analysis
source(here("05_sql.R"))

# Run the sensitivity analysis
source(here("06_sensitivity.R"))

# Generate the cleaning and analytical decision logs
source(here("07_logs.R"))

# Generate the data dictionary
source(here("08_dictionary.R"))

# Confirm that all analysis scripts have finished
print("Analysis pipeline completed successfully.")