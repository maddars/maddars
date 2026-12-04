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

       {{function1('STARTED_AT')}} AS DATE_STATUS,
       {{get_season('STARTED_AT')}} AS SEASON       
       from
       
     {{source('demo', 'bike')}} where
      STARTED_AT !='started_at'
      LIMIT 10)
      

      
    SELECT * from CTE
    