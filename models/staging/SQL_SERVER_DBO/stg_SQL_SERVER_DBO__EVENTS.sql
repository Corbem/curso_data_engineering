{{
  config(
    materialized='view'
  )
}}

WITH src_EVENTS AS (
    SELECT * 
    FROM {{ source('SQL_SERVER_DBO', 'EVENTS') }}
    ),

renamed_casted AS (
    SELECT
        EVENT_ID,
        md5(PAGE_URL) as ID_PAGE_URL,
        md5(EVENT_TYPE) as ID_EVENT_TYPE,
        USER_ID,
        PRODUCT_ID,
        SESSION_ID,
        CREATED_AT,
        ORDER_ID,
        _FIVETRAN_DELETED,
        CONVERT_TIMEZONE('UTC', _FIVETRAN_SYNCED) AS DATE_LOAD_UTC
    FROM src_EVENTS
    )

SELECT * FROM renamed_casted