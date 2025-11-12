{{
  config(
    materialized='view'
  )
}}

WITH src_STATES AS (
    SELECT
    *
    FROM {{ source('SQL_SERVER_DBO','ADDRESSES') }}
)

    SELECT
        MD5(STATE) AS STATE_ID,
        STATE,
        MD5(COUNTRY) AS COUNTRY_ID
    FROM src_STATES
    WHERE STATE IS NOT NULL
    GROUP BY STATE, COUNTRY