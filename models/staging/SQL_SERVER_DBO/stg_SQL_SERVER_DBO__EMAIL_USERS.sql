{{
  config(
    materialized='view'
  )
}}

WITH src_EMAIL_USERS AS (
    SELECT * 
    FROM {{ source('SQL_SERVER_DBO', 'USERS') }}
    )

    SELECT
        USER_ID,
        EMAIL,
        _FIVETRAN_DELETED,
        _FIVETRAN_SYNCED AS DATE_LOAD
    FROM src_EMAIL_USERS
    
