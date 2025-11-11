{{
  config(
    materialized='view'
  )
}}

WITH src_EVENT_PAGE_URL AS (
    SELECT
    *
    FROM {{ source('SQL_SERVER_DBO','EVENTS') }}
)

SELECT
    MD5(PAGE_URL) AS EVENT_PAGE_URL_ID,
    PAGE_URL
FROM src_EVENT_PAGE_URL
GROUP BY PAGE_URL