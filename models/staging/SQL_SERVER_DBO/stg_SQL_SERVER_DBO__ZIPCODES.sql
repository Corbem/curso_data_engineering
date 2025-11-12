{{
  config(
    materialized='view'
  )
}}

WITH src_ZIPCODES AS (
    SELECT
    *
    FROM {{ source('SQL_SERVER_DBO','ADDRESSES') }}
)

SELECT
    MD5(ZIPCODE) AS ZIPCODE_ID,
    ZIPCODE,
    MD5(STATE) AS STATE_ID
FROM src_ZIPCODES
WHERE ZIPCODE IS NOT NULL
GROUP BY ZIPCODE, STATE