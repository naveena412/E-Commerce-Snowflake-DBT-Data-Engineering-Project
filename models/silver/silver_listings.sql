{{
    config(
        materialized='incremental',
        unique_key='LISTING_ID',
        incremental_strategy='merge'
    )
}}

SELECT
    LISTING_ID,
    HOST_ID,
    TRIM(CITY) AS CITY,
    TRIM(COUNTRY) AS COUNTRY,
    PROPERTY_TYPE,
    ROOM_TYPE,
    ACCOMMODATES,
    PRICE_PER_NIGHT,
    {{ tag('PRICE_PER_NIGHT', 100, 250) }} AS PRICE_TIER,
    CREATED_AT
FROM {{ ref('bronze_listings') }}
{% if is_incremental() %}
    WHERE CREATED_AT > (SELECT COALESCE(MAX(CREATED_AT), '1900-01-01') FROM {{ this }})
{% endif %}