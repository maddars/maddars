With TRIPS as(
 select * 
FROM {{ source('demo', 'bike') }}

limit 10)
select * FROM TRIPS
