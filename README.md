# Maryland Crime Data Analysis | 1975–2020

## Project Overview

This project analyzes more than four decades of Maryland crime data, covering 1975–2020, to identify patterns across time, crime categories, and jurisdictions.

Completed as part of my work with Data in Motion, the analysis uses SQL in Google BigQuery to investigate how crime changed over time, where crime was concentrated, how population relates to population-adjusted crime rates, and which areas may warrant further attention based on the measures in the dataset.

## Analytical Focus

The investigation examines:

- Overall crime trends over time
- Crime category composition and individual category trends
- Crime distribution across Maryland jurisdictions
- Population-adjusted crime rates
- The relationship between population size and crime rates
- Changes in crime rates between 1975 and 2020
- Jurisdictions with high crime volume and high population-adjusted crime rates

## Tools

- Google BigQuery
- SQL
- Data analysis and data storytelling

## Data

**Study period:** 1975–2020  
**BigQuery dataset:** `maryland_crime`  
**Source table:** `raw_crime_data`

Crime rates are calculated using a standardized rate per 100,000 residents where appropriate to support comparisons across jurisdictions and time.

## SQL Investigation File

The accompanying SQL file preserves the investigation workflow used in BigQuery, organized from data validation and foundational analysis through the project's deeper challenge-question investigations.

The file includes the original analytical documentation, including purposes, business questions, approaches, formulas, and expected outcomes where they were documented in the working queries.

## Portfolio Context

This repository is a public-facing copy of the SQL analysis created for portfolio review. The original BigQuery project and underlying working environment remain separate from this repository.
