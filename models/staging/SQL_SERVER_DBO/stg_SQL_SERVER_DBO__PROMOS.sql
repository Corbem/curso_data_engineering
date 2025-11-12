{{
  config(
    materialized='view'
  )
}}

WITH src_PROMOS AS (
    SELECT * 
    FROM {{ source('SQL_SERVER_DBO', 'PROMOS') }}
),

renamed_casted AS (
    SELECT
        md5(PROMO_ID) AS PROMO_ID,
        PROMO_ID AS PROMO_NAME,
        DISCOUNT AS DISCOUNT_EU,
        CASE WHEN STATUS = 'active' THEN true ELSE false END ::boolean AS STATUS,
        CONVERT_TIMEZONE('UTC', _FIVETRAN_SYNCED) AS DATE_LOAD_UTC,
        _FIVETRAN_DELETED
    FROM src_PROMOS
    
    UNION ALL
    
    SELECT
        md5('0'),
        'NO PROMO',
        0 AS DISCOUNT_EU,        
        True,      
        CONVERT_TIMEZONE('UTC', CURRENT_TIMESTAMP()) AS DATE_LOAD_UTC,  -- Fecha actual
        NULL AS _FIVETRAN_DELETED
)

SELECT * FROM renamed_casted