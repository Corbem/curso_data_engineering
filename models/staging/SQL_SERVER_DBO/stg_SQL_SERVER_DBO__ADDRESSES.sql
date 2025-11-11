{{
  config(
    materialized='view'
  )
}}

WITH src_ADDRESSES AS (
    SELECT
    *
    FROM {{ source('SQL_SERVER_DBO','ADDRESSES') }}
)

SELECT
    ADDRESS_ID,
    ADDRESS AS ADDRESS_COMPLETED,
    REGEXP_REPLACE(ADDRESS, '[0-9]+', '') AS ADDRESS_STREET,
    MD5(ZIPCODE) AS ZIPCODE_ID,
    _FIVETRAN_DELETED,
    _FIVETRAN_SYNCED
FROM src_ADDRESSES