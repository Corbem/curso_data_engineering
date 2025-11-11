{{
  config(
    materialized='view'
  )
}}

WITH src_ORDERS AS (
    SELECT * 
    FROM {{ source('SQL_SERVER_DBO', 'ORDERS') }}
    ),

renamed_casted AS (
    SELECT
        ORDER_ID,
        SHIPPING_SERVICE,
        SHIPPING_COST,
        ADDRESS_ID,
        CREATED_AT,
        PROMO_ID,
        ESTIMATED_DELIVERY_AT,
        ORDER_COST,
        USER_ID,
        ORDER_TOTAL,
        DELIVERED_AT,
        TRACKING_ID,
        STATUS,
        _FIVETRAN_DELETED,
        CONVERT_TIMEZONE('UTC', _FIVETRAN_SYNCED) AS DATE_LOAD_UTC
    FROM src_ORDERS
    )

SELECT * FROM renamed_casted