{{ config(materialized='ephemeral') }}

SELECT *
FROM {{ ref('silver_listings') }}