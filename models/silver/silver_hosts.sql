{{
    config(
        materialized='incremental',
        unique_key='HOST_ID',
        incremental_strategy='merge'
    )
}}

SELECT
    HOST_ID,
    UPPER(TRIM(HOST_NAME)) AS HOST_NAME,
    HOST_SINCE,
    IS_SUPERHOST,
    RESPONSE_RATE,
    {{ tag('RESPONSE_RATE', 80, 95) }} AS RESPONSE_RATE_TIER,
    CREATED_AT
FROM {{ ref('bronze_hosts') }}
{% if is_incremental() %}
    WHERE CREATED_AT > (SELECT COALESCE(MAX(CREATED_AT), '1900-01-01') FROM {{ this }})
{% endif %}