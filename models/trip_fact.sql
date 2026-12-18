WITH TRIPS AS (
    SELECT 
        RIDE_ID,
        --RIDEABLE_TYPE,
        DATE(TO_TIMESTAMP(STARTED_AT)) AS TRIP_DATE,
        START_STATION_ID,
        END_STATION_ID,
        MEMBER_CASUAL,
        TIMESTAMPDIFF(
            SECOND,
            TO_TIMESTAMP(STARTED_AT),
            TO_TIMESTAMP(ENDED_AT)
        ) AS TRIP_DURATION

    FROM {{ ref('stg_bike') }}

    WHERE RIDE_ID != 'ride_id'

    LIMIT 10
)

SELECT * FROM TRIPS
