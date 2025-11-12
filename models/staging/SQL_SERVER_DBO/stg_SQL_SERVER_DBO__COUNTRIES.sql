{{
  config(
    materialized='view'
  )
}}

WITH src_COUNTRIES AS (
    SELECT * 
    FROM {{ source('SQL_SERVER_DBO', 'ADDRESSES') }}
    )

    SELECT
        md5(COUNTRY) AS COUNTRY_ID
        ,COUNTRY
    FROM src_COUNTRIES
    GROUP BY COUNTRY
    

