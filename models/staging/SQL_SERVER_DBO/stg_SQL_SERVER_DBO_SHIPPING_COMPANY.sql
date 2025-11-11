{{
  config(
    materialized='view'
  )
}}

WITH src_SHIPPING_COMPANY AS (
    SELECT * 
    FROM {{ source('SQL_SERVER_DBO', 'ORDERS') }}
    )

    SELECT
        md5(shipping_service) AS id_shipping_service,
        shipping_service
    FROM src_SHIPPING_COMPANY
    GROUP BY shipping_service
    