{{
  config(
    materialized='view'
  )
}}

WITH src_PHONE_USERS AS (
    SELECT * 
    FROM {{ source('SQL_SERVER_DBO', 'USERS') }}
    )

    SELECT
        USER_ID,
        PHONE_NUMBER,
        _FIVETRAN_DELETED,
        _FIVETRAN_SYNCED AS DATE_LOAD
    FROM src_PHONE_USERS