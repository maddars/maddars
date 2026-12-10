With BIKE as (SELECT 
distinct
 START_STATION_ID,
 START_STATION_NAME,
 start_lat as station_lat,
 start_ING as start_station_lng 

from {{ source('demo', 'bike') }}
where RIDE_ID !='ride_id' 

limit 10)

SELECT* from BIKE

