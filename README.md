# Airbnb Accommodation Prices Across Ireland

## Project Overview

This project investigates regional differences in advertised Airbnb
nightly accommodation prices across Ireland using a September 2026
dataset from Inside Airbnb.

## Intended User

Failte Ireland's tourism research and insights team.

## Business Decision

Identify regions and accommodation types requiring closer
accommodation price monitoring.

## Research Questions

1. Which regions have the highest and lowest median advertised
   nightly prices?
2. How do prices differ between entire properties and private
   rooms across regions?
3. Is accommodation capacity associated with higher nightly prices?

## Dataset

Source: Inside Airbnb
Snapshot: 17 September 2026
Licence: CC BY 4.0

Original dataset: 32,390 listings and 96 variables.
Cleaned dataset: 25,247 listings and 11 variables.

Place the original listings.csv file inside data/raw/.

## Software Environment

R version 4.6.2 (2026-10-29 ucrt)

## Required Packages

The following R packages and versions were used:

| Package | Version |
|---------|---------|
| tidyverse | 2.0.0 |
| here | 1.0.2 |
| DBI | 1.4.0 |
| RSQLite | 3.54.1 |
| quarto | 1.5.1 |
| knitr | 1.52 |

## Running the Project

Open Airbnb_Analytics.Rproj in RStudio.

Install the required packages if necessary.

Run the following command:

    source("run_all.R")

The pipeline imports, cleans, validates and analyses the dataset.
Tables, charts and documentation are generated automatically.

## Project Structure

- 01_import.R: Data import and inspection
- 02_clean.R: Data cleaning and validation
- 03_eda.R: Exploratory data analysis
- 04_analysis.R: Regional and accommodation price analysis
- 05_sql.R: SQL summary statistics
- 06_sensitivity.R: Sensitivity analysis
- 07_logs.R: Cleaning and decision logs
- 08_dictionary.R: Data dictionary
- run_all.R: Automated analysis pipeline
- data/raw/: Original dataset
- data/processed/: Cleaned dataset
- outputs/: Generated tables and visualisations
- logs/: Project documentation
- sql/: SQL query
- report/: Technical report

## Configurable Parameter

The min_listings parameter in 04_analysis.R specifies the
minimum sample size required for group comparisons.
The default value is 30 listings.

## Key Findings

- The national median advertised nightly price was EUR 179.
- The South-West had the highest overall regional median.
- The Midlands had the lowest overall regional median.
- Dublin had the highest median price for entire properties.
- Accommodation capacity had a positive Spearman correlation
  with price of approximately 0.676.
- Dublin had the highest percentage of missing prices at 42.5%.

## Limitations

Advertised prices do not necessarily represent actual paid prices.
Airbnb does not represent the entire accommodation market.
Missing prices may introduce selection bias.
The analysis does not establish causal relationships.

## AI Declaration

ChatGPT was used to assist with GitHub commands.

The analysis was executed and checked in RStudio.