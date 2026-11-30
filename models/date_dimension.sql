WITH CTE AS (
    SELECT
    TO_TIMESTAMP(STARTED_AT) AS STARTED_AT,
    DATE(TO_TIMESTAMP(STARTED_AT)) AS DATE_STARTEDAT,
    HOUR (TO_TIMESTAMP(STARTED_AT)) AS HOUR_STARTED,

    CASE 
    WHEN DAYNAME(TO_TIMESTAMP(STARTED_AT)) IN ('Sun', 'Sat') 
    then 'weekend'
    else 'aweekday'
    END AS DAY_type,

    CASE
    WHEN MONTH(TO_TIMESTAMP(STARTED_AT)) IN (12,1,2)
    THEN 'winter'
    WHEN MONTH(TO_TIMESTAMP(STARTED_AT)) IN (3,4,5)
    THEN 'spring'
    WHEN MONTH(TO_TIMESTAMP(STARTED_AT)) IN (6,7,8) 
    THEN 'summer'
    ELSE 'autumn'
    end as SEASON


    from 
     {{source('demo', 'bike')}} where
      STARTED_AT !='started_at'
      LIMIT 10)
    SELECT * from CTE
    