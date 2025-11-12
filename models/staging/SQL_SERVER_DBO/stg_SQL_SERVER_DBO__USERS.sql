{{
  config(
    materialized='view'
  )
}}

WITH src_USERS AS (
    SELECT * 
    FROM {{ source('SQL_SERVER_DBO', 'USERS') }}
    ),

renamed_casted AS (
    SELECT
          USER_ID
        , FIRST_NAME
        , CONVERT_TIMEZONE('UTC', UPDATED_AT) ::DATETIME AS UPDATED_AT
        , ADDRESS_ID
        , LAST_NAME
        , CONVERT_TIMEZONE('UTC', CREATED_AT) ::DATETIME AS CREATED_AT
        , TOTAL_ORDERS
        , _FIVETRAN_DELETED AS _FIVETRAN_DELETED
        , CONVERT_TIMEZONE('UTC', _FIVETRAN_SYNCED) AS _FIVETRAN_SYNCED_UTC
    FROM src_USERS
    )

SELECT * FROM renamed_casted