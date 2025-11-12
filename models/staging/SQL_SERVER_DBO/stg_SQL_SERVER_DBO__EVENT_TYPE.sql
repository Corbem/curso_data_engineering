{{
  config(
    materialized='view'
  )
}}

WITH src_EVENT_TYPE AS (
    SELECT
    *
    FROM {{ source('SQL_SERVER_DBO','EVENTS') }}
)

SELECT
    MD5(EVENT_TYPE) AS EVENT_TYPE_ID,
    EVENT_TYPE
FROM src_EVENT_TYPE
GROUP BY EVENT_TYPE