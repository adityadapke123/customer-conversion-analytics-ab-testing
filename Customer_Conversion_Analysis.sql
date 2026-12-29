-- Project: Customer Conversion Analytics & A/B Testing
-- Author: Aditya Laxman
-- Objective: Evaluate customer conversion performance.

USE customer_conversion;

-- Dataset import (requires an existing empty ab_testing table)
-- Replace the CSV path before importing.
-- Skip this step if the dataset is already loaded.

/*
LOAD DATA LOCAL INFILE
'YOUR_DATASET_PATH/AB_Testing_Cleaned.csv'
INTO TABLE ab_testing
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(user_id, `timestamp`, `group`, landing_page, converted, @country)
SET country = TRIM(TRAILING '\r' FROM @country);
*/

-- 1. Validate total records and unique users

SELECT COUNT(*) AS total_records,
       COUNT(DISTINCT user_id) AS unique_users
FROM ab_testing;


-- 2. Inspect sample records

SELECT *
FROM ab_testing
LIMIT 5;


-- 3. Calculate overall conversion KPIs

SELECT
    COUNT(*) AS total_users,
    SUM(converted) AS total_conversions,
    COUNT(*) - SUM(converted) AS non_converted_users,
    ROUND(AVG(converted) * 100, 4) AS conversion_rate
FROM ab_testing;


-- 4. Compare landing page performance

SELECT
    `group`,
    landing_page,
    COUNT(*) AS total_users,
    SUM(converted) AS total_conversions,
    ROUND(AVG(converted) * 100, 4) AS conversion_rate
FROM ab_testing
GROUP BY `group`, landing_page;


-- 5. Calculate conversion difference and relative lift

WITH conversion_rates AS (
    SELECT
        AVG(CASE WHEN `group` = 'control'
            THEN converted END) AS control_rate,
        AVG(CASE WHEN `group` = 'treatment'
            THEN converted END) AS treatment_rate
    FROM ab_testing
)

SELECT
    ROUND(control_rate * 100, 4) AS old_page_rate,
    ROUND(treatment_rate * 100, 4) AS new_page_rate,

    ROUND((treatment_rate - control_rate) * 100, 4)
        AS difference_pp,

    ROUND((treatment_rate - control_rate)
        / control_rate * 100, 4) AS relative_lift_pct
FROM conversion_rates;


-- 6. Analyze daily conversion trends

SELECT
    DATE(`timestamp`) AS experiment_date,
    `group`,
    COUNT(*) AS total_users,
    SUM(converted) AS total_conversions,
    ROUND(AVG(converted) * 100, 4) AS conversion_rate
FROM ab_testing
GROUP BY DATE(`timestamp`), `group`
ORDER BY experiment_date, `group`;
