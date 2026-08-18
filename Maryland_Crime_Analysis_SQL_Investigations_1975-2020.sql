-- ============================================================
-- Maryland Crime Data Analysis | SQL Investigation Portfolio
-- Analysis period: 1975–2020
-- BigQuery project: maryland-crime-analysis
-- Dataset: maryland_crime
-- Source table: raw_crime_data
--
-- Organization:
-- 00–03 = Foundation / core analytical investigations
-- 04–07 = Challenge-question investigations
--
-- NOTE:
-- Sections are populated only from SQL that has been provided or
-- verified. No query logic is invented in this portfolio copy.
-- ============================================================


-- ============================================================
-- 00_data_validation
-- ============================================================

SELECT *
FROM `maryland-crime-analysis.maryland_crime.raw_crime_data`
LIMIT 10;

SELECT COUNT(*) AS total_rows
FROM `maryland-crime-analysis.maryland_crime.raw_crime_data`;

-- ============================================================
-- 01_crime_trends_over_time
-- ============================================================

-- Investigation 1: Overall Crime Trends Over Time
--
-- Purpose:
-- Analyze how overall reported crime changed across Maryland
-- over time by measuring the annual GRAND TOTAL of reported
-- crimes.
--
-- Business Question:
-- Has total reported crime increased, decreased, or remained
-- relatively stable from 1975 to 2020?
--
-- Metric:
-- GRAND TOTAL
-- ============================================================

SELECT
    YEAR,
    SUM(`GRAND TOTAL`) AS total_crimes
FROM `maryland-crime-analysis.maryland_crime.raw_crime_data`
GROUP BY YEAR
ORDER BY YEAR;

-- ============================================================
-- Investigation 1.2: Identify Peak Crime Years
--
-- Purpose:
-- Determine which years experienced the highest volume of
-- reported crimes across Maryland.
--
-- Business Question:
-- Which years had the highest reported crime totals?
--
-- Analysis Approach:
-- Aggregate GRAND TOTAL crime values by YEAR and rank years
-- from highest to lowest crime volume.
--
-- Expected Outcome:
-- Identify peak crime periods for further investigation.
-- ============================================================

SELECT
  YEAR,
  SUM(`GRAND TOTAL`) AS total_crimes
FROM `maryland-crime-analysis.maryland_crime.raw_crime_data`
GROUP BY YEAR
ORDER BY total_crimes DESC
LIMIT 10;

-- ============================================================
-- Investigation 1.3: Identify Lowest Crime Years
--
-- Purpose:
-- Determine which years experienced the lowest volume of
-- reported crimes across Maryland.
--
-- Business Question:
-- Which years had the lowest reported crime totals?
--
-- Analysis Approach:
-- Aggregate GRAND TOTAL crime values by YEAR and rank years
-- from lowest to highest crime volume.
--
-- Expected Outcome:
-- Identify years with the lowest reported crime levels and
-- compare them against the previously identified peak years
-- to better understand long-term crime trends.
-- ============================================================

SELECT
    YEAR,
    SUM(`GRAND TOTAL`) AS total_crimes
FROM `maryland-crime-analysis.maryland_crime.raw_crime_data`
GROUP BY YEAR
ORDER BY total_crimes ASC
LIMIT 10;
-- ============================================================
-- 02_crime_distribution_analysis
-- ============================================================

-- ============================================================
-- CORE ANALYSIS — 02_crime_distribution_analysis
-- ============================================================

-- Investigation 2.1: Crime Category Composition
--
-- Purpose:
-- Determine which crime categories contributed the largest
-- number of reported crimes across Maryland from 1975–2020.
--
-- Business Question:
-- Which offense categories account for the greatest share of
-- reported crime?
--
-- Analysis Approach:
-- Sum each crime category across all jurisdictions and years
-- to compare their overall contribution.
--
-- Expected Outcome:
-- Identify the largest crime categories to prioritize during
-- future trend analysis.

SELECT
    SUM(MURDER) AS total_murders,
    SUM(RAPE) AS total_rapes,
    SUM(ROBBERY) AS total_robberies,
    SUM(`AGG_ ASSAULT`) AS total_aggravated_assaults,
    SUM(`B & E`) AS total_breaking_entering,
    SUM(`LARCENY THEFT`) AS total_larceny_thefts,
    SUM(`M_V THEFT`) AS total_motor_vehicle_thefts
FROM `maryland-crime-analysis.maryland_crime.raw_crime_data`;

-- Investigation 2.2: Larceny Theft Trend Over Time
SELECT YEAR, SUM(`LARCENY THEFT`) AS total_larceny_thefts
FROM `maryland-crime-analysis.maryland_crime.raw_crime_data`
GROUP BY YEAR
ORDER BY YEAR;

-- Investigation 2.3: Breaking & Entering Trend Over Time
SELECT YEAR, SUM(`B & E`) AS total_breaking_entering
FROM `maryland-crime-analysis.maryland_crime.raw_crime_data`
GROUP BY YEAR
ORDER BY YEAR;

-- Investigation 2.4: Motor Vehicle Theft Trend Over Time
SELECT YEAR, SUM(`M_V THEFT`) AS total_motor_vehicle_thefts
FROM `maryland-crime-analysis.maryland_crime.raw_crime_data`
GROUP BY YEAR
ORDER BY YEAR;

-- Investigation 2.5: Aggravated Assault Trend Over Time
SELECT YEAR, SUM(`AGG_ ASSAULT`) AS total_aggravated_assaults
FROM `maryland-crime-analysis.maryland_crime.raw_crime_data`
GROUP BY YEAR
ORDER BY YEAR;

-- Investigation 2.6: Robbery Trend Over Time
SELECT YEAR, SUM(ROBBERY) AS total_robberies
FROM `maryland-crime-analysis.maryland_crime.raw_crime_data`
GROUP BY YEAR
ORDER BY YEAR;

-- Investigation 2.7: Rape Trend Over Time
SELECT YEAR, SUM(RAPE) AS total_rapes
FROM `maryland-crime-analysis.maryland_crime.raw_crime_data`
GROUP BY YEAR
ORDER BY YEAR;

-- Investigation 2.8: Murder Trend Over Time
SELECT YEAR, SUM(MURDER) AS total_murders
FROM `maryland-crime-analysis.maryland_crime.raw_crime_data`
GROUP BY YEAR
ORDER BY YEAR;


-- ============================================================
-- 03_Crime_Distribution_by_Jurisdiction
-- ============================================================

-- Investigation 03.1: Crime Distribution by Jurisdiction
--
-- Purpose:
-- Identify which Maryland jurisdictions reported the highest
-- total number of crimes across the study period.
--
-- Business Question:
-- Which jurisdictions contributed the largest share of
-- reported crime from 1975–2020?
--
-- Analysis Approach:
-- Aggregate GRAND TOTAL by JURISDICTION and rank results
-- from highest to lowest.
--
-- Expected Outcome:
-- Establish statewide crime distribution before examining
-- crime rates and population-adjusted comparisons.
-- ============================================================

SELECT
    JURISDICTION,
    SUM(`GRAND TOTAL`) AS total_crimes
FROM `maryland-crime-analysis.maryland_crime.raw_crime_data`
GROUP BY JURISDICTION
ORDER BY total_crimes DESC;

-- ============================================================
-- Investigation 03.2: Average Crime Rate by Jurisdiction
--
-- Purpose:
-- Compare Maryland jurisdictions using their average annual
-- crime rate per 100,000 residents from 1975–2020.
--
-- Business Question:
-- Which jurisdictions consistently experienced the highest
-- crime rates after accounting for population size?
--
-- Analysis Approach:
-- Calculate the average OVERALL CRIME RATE PER 100_000 PEOPLE
-- for each jurisdiction across all available years.
--
-- Expected Outcome:
-- Identify jurisdictions with the greatest relative crime
-- burden rather than simply the highest crime volume.
-- ============================================================

SELECT
    JURISDICTION,
    ROUND(AVG(`OVERALL CRIME RATE PER 100_000 PEOPLE`), 2) AS avg_crime_rate_per_100k
FROM `maryland-crime-analysis.maryland_crime.raw_crime_data`
GROUP BY JURISDICTION
ORDER BY avg_crime_rate_per_100k DESC;

-- ============================================================
-- Investigation 03.3: Crime Change Over Time by Jurisdiction
--
-- Purpose:
-- Evaluate how crime levels changed within each Maryland
-- jurisdiction from the beginning to the end of the study.
--
-- Business Question:
-- Which jurisdictions experienced the greatest improvement
-- or increase in reported crime over time?
--
-- Analysis Approach:
-- Compare total reported crime in 1975 versus 2020 for each
-- jurisdiction.
--
-- Expected Outcome:
-- Identify jurisdictions with significant long-term changes
-- requiring additional investigation.
-- ============================================================

SELECT
    JURISDICTION,

    SUM(CASE 
        WHEN YEAR = 1975 THEN `GRAND TOTAL`
        ELSE 0
    END) AS crime_1975,

    SUM(CASE 
        WHEN YEAR = 2020 THEN `GRAND TOTAL`
        ELSE 0
    END) AS crime_2020

FROM `maryland-crime-analysis.maryland_crime.raw_crime_data`

GROUP BY JURISDICTION
ORDER BY crime_2020 DESC;

-- ============================================================
-- Investigation 03.4: Percentage Crime Change by Jurisdiction
--
-- Purpose:
-- Calculate the relative change in reported crime levels
-- between 1975 and 2020.
--
-- Business Question:
-- Which jurisdictions experienced the greatest proportional
-- improvement or increase over the study period?
--
-- Analysis Approach:
-- Compare the difference between 2020 and 1975 crime totals,
-- then divide by the 1975 baseline to calculate percentage
-- change.
--
-- Formula:
-- ((2020 Crime - 1975 Crime) / 1975 Crime) * 100
--
-- Expected Outcome:
-- Identify jurisdictions with the greatest relative changes
-- regardless of starting crime volume.
-- ============================================================

SELECT
    JURISDICTION,

    SUM(CASE 
        WHEN YEAR = 1975 THEN `GRAND TOTAL`
        ELSE 0
    END) AS crime_1975,

    SUM(CASE 
        WHEN YEAR = 2020 THEN `GRAND TOTAL`
        ELSE 0
    END) AS crime_2020,

    ROUND(
        (
            (
                SUM(CASE WHEN YEAR = 2020 THEN `GRAND TOTAL` ELSE 0 END)
                -
                SUM(CASE WHEN YEAR = 1975 THEN `GRAND TOTAL` ELSE 0 END)
            )
            /
            SUM(CASE WHEN YEAR = 1975 THEN `GRAND TOTAL` ELSE 0 END)
        ) * 100,
    2) AS percent_change

FROM `maryland-crime-analysis.maryland_crime.raw_crime_data`

GROUP BY JURISDICTION

ORDER BY percent_change ASC;

-- ============================================================
-- Investigation 03.5: Crime Category Composition by Jurisdiction
--
-- Purpose:
-- Identify which crime categories contribute most to each
-- jurisdiction's overall crime profile.
--
-- Business Question:
-- Are jurisdictions experiencing crime driven by the same
-- categories, or do crime patterns vary by location?
--
-- Analysis Approach:
-- Aggregate major crime categories by jurisdiction across
-- the full study period.
--
-- Expected Outcome:
-- Identify whether jurisdictions require different
-- intervention strategies based on their crime composition.
-- ============================================================

SELECT
    JURISDICTION,

    SUM(MURDER) AS total_murders,
    SUM(RAPE) AS total_rapes,
    SUM(ROBBERY) AS total_robberies,
    SUM(`AGG_ ASSAULT`) AS total_aggravated_assaults,
    SUM(`B & E`) AS total_breaking_entering,
    SUM(`LARCENY THEFT`) AS total_larceny_thefts,
    SUM(`M_V THEFT`) AS total_motor_vehicle_thefts

FROM `maryland-crime-analysis.maryland_crime.raw_crime_data`

GROUP BY JURISDICTION

ORDER BY total_larceny_thefts DESC;
-- ============================================================
-- 04_challenge_geographical_analysis
-- ============================================================

-- CHALLENGE QUESTION 03: GEOGRAPHICAL ANALYSIS
-- ============================================================
-- Goal:
-- Identify jurisdictions with the highest and lowest
-- average annual crime rates.
--
-- Crime Rate Formula:
-- (Total Reported Crimes / Population) × 100,000
--
-- Why per 100,000?
-- Using a standardized population base allows us to compare
-- jurisdictions of different population sizes more fairly.
-- ============================================================

SELECT
  JURISDICTION,

  -- Calculate the average annual crime rate
  -- for each jurisdiction across the available years.
  ROUND(
    AVG(
      SAFE_DIVIDE(`GRAND TOTAL`, POPULATION) * 100000
    ),
    2
  ) AS avg_crime_rate_per_100k,

  -- Confirm how many years are represented
  -- for each jurisdiction.
  COUNT(DISTINCT YEAR) AS years_analyzed

FROM `maryland-crime-analysis.maryland_crime.raw_crime_data`

-- Prevent division by zero or invalid population values.
WHERE POPULATION > 0

GROUP BY JURISDICTION

-- Highest average rate first.
ORDER BY avg_crime_rate_per_100k DESC;

-- ============================================================
-- 03: STATEWIDE CRIME RATE
-- ============================================================
-- Goal:
-- Calculate Maryland's statewide crime rate for each year,
-- then calculate the average statewide rate across 1975–2020.
--
-- Why calculate the statewide rate this way?
-- We combine the total reported crimes and population across
-- all jurisdictions for each year before calculating the rate.
-- This gives larger jurisdictions appropriate weight based on
-- their population rather than treating every jurisdiction
-- as the same size.
--
-- Crime Rate Formula:
-- (Total Reported Crimes / Total Population) × 100,000
-- ============================================================

SELECT
  YEAR,
  SUM(`GRAND TOTAL`) AS statewide_total_crimes,
  SUM(POPULATION) AS statewide_population,
  ROUND(
    SAFE_DIVIDE(
      SUM(`GRAND TOTAL`),
      SUM(POPULATION)
    ) * 100000,
    2
  ) AS statewide_crime_rate_per_100k
FROM `maryland-crime-analysis.maryland_crime.raw_crime_data`
WHERE POPULATION > 0
GROUP BY YEAR
ORDER BY YEAR;

-- ============================================================
-- 03: JURISDICTION VS. STATE AVERAGE
-- ============================================================
-- Goal:
-- Compare each jurisdiction's average annual crime rate
-- with Maryland's average statewide crime rate.
--
-- Comparison Formula:
-- ((Jurisdiction Rate - State Rate) / State Rate) × 100
--
-- A positive percentage means the jurisdiction is ABOVE
-- the statewide average.
--
-- A negative percentage means the jurisdiction is BELOW
-- the statewide average.
-- ============================================================

WITH jurisdiction_rates AS (
  SELECT
    JURISDICTION,
    AVG(
      SAFE_DIVIDE(`GRAND TOTAL`, POPULATION) * 100000
    ) AS avg_jurisdiction_rate
  FROM `maryland-crime-analysis.maryland_crime.raw_crime_data`
  WHERE POPULATION > 0
  GROUP BY JURISDICTION
),

statewide_rates AS (
  SELECT
    YEAR,
    SAFE_DIVIDE(
      SUM(`GRAND TOTAL`),
      SUM(POPULATION)
    ) * 100000 AS statewide_rate
  FROM `maryland-crime-analysis.maryland_crime.raw_crime_data`
  WHERE POPULATION > 0
  GROUP BY YEAR
),

state_average AS (
  SELECT
    AVG(statewide_rate) AS avg_statewide_rate
  FROM statewide_rates
)

SELECT
  j.JURISDICTION,
  ROUND(j.avg_jurisdiction_rate, 2)
    AS avg_crime_rate_per_100k,
  ROUND(s.avg_statewide_rate, 2)
    AS avg_statewide_rate_per_100k,
  ROUND(
    (
      (j.avg_jurisdiction_rate - s.avg_statewide_rate)
      / s.avg_statewide_rate
    ) * 100,
    2
  ) AS percent_difference_from_state_avg
FROM jurisdiction_rates j
CROSS JOIN state_average s
ORDER BY avg_crime_rate_per_100k DESC;
-- ============================================================
-- 05_challenge_population_correlation
-- ============================================================

-- CHALLENGE QUESTION 04: POPULATION CORRELATION
-- ============================================================
-- Question:
-- Is there a correlation between population size and crime
-- rates in different jurisdictions?
-- Does a larger population necessarily mean higher crime rates?
--
-- Goal:
-- Compare each jurisdiction's average population with its
-- average annual crime rate per 100,000 people.
--
-- Correlation:
-- A correlation value (r) ranges from -1 to +1.
--
--   +1 = strong positive relationship
--    0 = little/no linear relationship
--   -1 = strong negative relationship
--
-- Important:
-- We are comparing POPULATION with a population-adjusted
-- CRIME RATE, not with the raw number of reported crimes.
-- ============================================================

WITH jurisdiction_data AS (

  SELECT
    JURISDICTION,

    -- Average population across the 1975–2020 study period.
    AVG(POPULATION) AS avg_population,

    -- Average annual crime rate per 100,000 residents.
    AVG(
      SAFE_DIVIDE(`GRAND TOTAL`, POPULATION) * 100000
    ) AS avg_crime_rate_per_100k

  FROM `maryland-crime-analysis.maryland_crime.raw_crime_data`

  WHERE POPULATION > 0

  GROUP BY JURISDICTION
)

SELECT
  JURISDICTION,

  -- Average population for the jurisdiction.
  ROUND(avg_population, 0) AS avg_population,

  -- Average annual crime rate.
  ROUND(avg_crime_rate_per_100k, 2)
    AS avg_crime_rate_per_100k,

  -- Correlation between population and crime rate.
  ROUND(
    CORR(
      avg_population,
      avg_crime_rate_per_100k
    ) OVER (),
    3
  ) AS population_crime_rate_correlation

FROM jurisdiction_data

ORDER BY avg_population DESC;
-- ============================================================
-- 06_challenge_crime_rate_changes
-- ============================================================

-- CHALLENGE QUESTION 05: CRIME RATE CHANGES
-- ============================================================
-- Question:
-- Which crime types have experienced the most significant
-- increases or decreases over the study period?
--
-- First step:
-- Review the dataset's existing PERCENT CHANGE field to
-- understand how it is represented before using it in our
-- analysis.
--
-- This prevents us from assuming that the field represents
-- a statewide crime-rate change when it may have been
-- calculated at another level.
-- ============================================================

SELECT
  YEAR,
  JURISDICTION,
  `PERCENT CHANGE`
FROM `maryland-crime-analysis.maryland_crime.raw_crime_data`
ORDER BY YEAR, JURISDICTION;

-- ============================================================
-- 05: CRIME RATE CHANGES
-- ============================================================
-- Goal:
-- Compare crime rates in 1975 with crime rates in 2020
-- for each major crime category.
--
-- Why use crime rates instead of raw counts?
-- Maryland's population changed considerably between 1975
-- and 2020. A population-adjusted rate provides a fairer
-- comparison across time.
--
-- Crime Rate Formula:
-- (Crime Count / Population) × 100,000
--
-- Percent Change Formula:
-- ((2020 Rate - 1975 Rate) / 1975 Rate) × 100
-- ============================================================

WITH yearly_totals AS (

  SELECT
    YEAR,
    SUM(POPULATION) AS statewide_population,
    SUM(MURDER) AS murder,
    SUM(RAPE) AS rape,
    SUM(ROBBERY) AS robbery,
    SUM(`AGG_ ASSAULT`) AS aggravated_assault,
    SUM(`B & E`) AS breaking_entering,
    SUM(`LARCENY THEFT`) AS larceny_theft,
    SUM(`M_V THEFT`) AS motor_vehicle_theft
  FROM `maryland-crime-analysis.maryland_crime.raw_crime_data`
  WHERE POPULATION > 0
  GROUP BY YEAR
),

crime_rates AS (

  SELECT
    YEAR,
    SAFE_DIVIDE(murder, statewide_population) * 100000
      AS murder_rate,
    SAFE_DIVIDE(rape, statewide_population) * 100000
      AS rape_rate,
    SAFE_DIVIDE(robbery, statewide_population) * 100000
      AS robbery_rate,
    SAFE_DIVIDE(aggravated_assault, statewide_population) * 100000
      AS aggravated_assault_rate,
    SAFE_DIVIDE(breaking_entering, statewide_population) * 100000
      AS breaking_entering_rate,
    SAFE_DIVIDE(larceny_theft, statewide_population) * 100000
      AS larceny_theft_rate,
    SAFE_DIVIDE(motor_vehicle_theft, statewide_population) * 100000
      AS motor_vehicle_theft_rate
  FROM yearly_totals
),

comparison AS (

  SELECT
    'Murder' AS crime_type,
    MAX(IF(YEAR = 1975, murder_rate, NULL)) AS rate_1975,
    MAX(IF(YEAR = 2020, murder_rate, NULL)) AS rate_2020
  FROM crime_rates

  UNION ALL

  SELECT
    'Rape',
    MAX(IF(YEAR = 1975, rape_rate, NULL)),
    MAX(IF(YEAR = 2020, rape_rate, NULL))
  FROM crime_rates

  UNION ALL

  SELECT
    'Robbery',
    MAX(IF(YEAR = 1975, robbery_rate, NULL)),
    MAX(IF(YEAR = 2020, robbery_rate, NULL))
  FROM crime_rates

  UNION ALL

  SELECT
    'Aggravated Assault',
    MAX(IF(YEAR = 1975, aggravated_assault_rate, NULL)),
    MAX(IF(YEAR = 2020, aggravated_assault_rate, NULL))
  FROM crime_rates

  UNION ALL

  SELECT
    'Breaking & Entering',
    MAX(IF(YEAR = 1975, breaking_entering_rate, NULL)),
    MAX(IF(YEAR = 2020, breaking_entering_rate, NULL))
  FROM crime_rates

  UNION ALL

  SELECT
    'Larceny Theft',
    MAX(IF(YEAR = 1975, larceny_theft_rate, NULL)),
    MAX(IF(YEAR = 2020, larceny_theft_rate, NULL))
  FROM crime_rates

  UNION ALL

  SELECT
    'Motor Vehicle Theft',
    MAX(IF(YEAR = 1975, motor_vehicle_theft_rate, NULL)),
    MAX(IF(YEAR = 2020, motor_vehicle_theft_rate, NULL))
  FROM crime_rates
)

SELECT
  crime_type,
  ROUND(rate_1975, 2) AS rate_1975_per_100k,
  ROUND(rate_2020, 2) AS rate_2020_per_100k,
  ROUND(
    SAFE_DIVIDE(
      rate_2020 - rate_1975,
      rate_1975
    ) * 100,
    2
  ) AS percent_change_1975_to_2020
FROM comparison
ORDER BY percent_change_1975_to_2020 DESC;
-- ============================================================
-- 07_challenge_crime_hotspots
-- ============================================================

-- CHALLENGE QUESTION 06: CRIME HOTSPOTS & RESOURCE PRIORITY
-- ============================================================
-- Question:
-- Which areas should be prioritized for increased policing
-- and resource allocation?
--
-- Goal:
-- Identify jurisdictions with both:
--   1. High overall reported crime volume, and
--   2. High population-adjusted crime rates.
--
-- Why use both measures?
-- Crime volume shows where the largest overall burden occurs.
-- Crime rate shows where reported crime is high relative
-- to population size.
--
-- Important:
-- A "priority area" in this analysis does not automatically
-- mean a jurisdiction is more dangerous. It identifies areas
-- that warrant further attention based on the measures in
-- this dataset.
-- ============================================================

WITH jurisdiction_analysis AS (

  SELECT
    JURISDICTION,

    -- Total reported crime across the full study period.
    SUM(`GRAND TOTAL`) AS total_reported_crime,

    -- Average annual population across the study period.
    AVG(POPULATION) AS avg_population,

    -- Average annual crime rate per 100,000 residents.
    AVG(
      SAFE_DIVIDE(`GRAND TOTAL`, POPULATION) * 100000
    ) AS avg_crime_rate_per_100k,

    -- Number of years represented in the analysis.
    COUNT(DISTINCT YEAR) AS years_analyzed

  FROM `maryland-crime-analysis.maryland_crime.raw_crime_data`

  WHERE POPULATION > 0

  GROUP BY JURISDICTION
),

statewide_rate AS (

  -- Calculate Maryland's average statewide crime rate
  -- to use as the comparison benchmark.
  SELECT
    AVG(annual_statewide_rate) AS avg_statewide_rate

  FROM (

    SELECT
      YEAR,

      SAFE_DIVIDE(
        SUM(`GRAND TOTAL`),
        SUM(POPULATION)
      ) * 100000 AS annual_statewide_rate

    FROM `maryland-crime-analysis.maryland_crime.raw_crime_data`

    WHERE POPULATION > 0

    GROUP BY YEAR
  )
)

SELECT
  j.JURISDICTION,

  j.total_reported_crime,

  ROUND(j.avg_population, 0)
    AS avg_population,

  ROUND(j.avg_crime_rate_per_100k, 2)
    AS avg_crime_rate_per_100k,

  ROUND(s.avg_statewide_rate, 2)
    AS statewide_avg_rate_per_100k,

  -- Shows how far above or below the statewide rate
  -- each jurisdiction falls.
  ROUND(
    (
      (j.avg_crime_rate_per_100k - s.avg_statewide_rate)
      / s.avg_statewide_rate
    ) * 100,
    2
  ) AS percent_difference_from_state_avg,

  j.years_analyzed

FROM jurisdiction_analysis j

CROSS JOIN statewide_rate s

ORDER BY
  j.total_reported_crime DESC;
