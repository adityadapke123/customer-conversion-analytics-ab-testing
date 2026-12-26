USE customer_conversion;

SHOW TABLES;

SELECT COUNT(*) AS total_records
FROM ab_testing;

USE customer_conversion;

TRUNCATE TABLE ab_testing;

SELECT COUNT(*) FROM ab_testing;

SHOW GLOBAL VARIABLES LIKE 'local_infile';

SET GLOBAL local_infile = 1;

SHOW GLOBAL VARIABLES LIKE 'local_infile';

USE customer_conversion;

LOAD DATA LOCAL INFILE
'C:/Users/adity/Documents/Customer_Conversion_Experimentation_Analytics/02_Working_Data/AB_Testing_Cleaned.csv'
INTO TABLE ab_testing
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(user_id, `timestamp`, `group`, landing_page, converted, @country)
SET country = TRIM(TRAILING '\r' FROM @country);

SELECT COUNT(*) AS total_records,
       COUNT(DISTINCT user_id) AS unique_users
FROM ab_testing;

SELECT * FROM ab_testing
LIMIT 5;

SELECT 
    COUNT(*) AS total_users,
    SUM(converted) AS total_conversions,
    COUNT(*) - SUM(converted) AS non_converted_users,
    ROUND(AVG(converted) * 100, 4) AS conversion_rate
FROM ab_testing;

SELECT 
    `group`,
    landing_page,
    COUNT(*) AS total_users,
    SUM(converted) AS total_conversions,
    ROUND(AVG(converted) * 100, 4) AS conversion_rate
FROM ab_testing
GROUP BY `group`, landing_page;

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

SELECT
    DATE(`timestamp`) AS experiment_date,
    `group`,
    COUNT(*) AS total_users,
    SUM(converted) AS total_conversions,
    ROUND(AVG(converted) * 100, 4) AS conversion_rate
FROM ab_testing
GROUP BY DATE(`timestamp`), `group`
ORDER BY experiment_date, `group`;