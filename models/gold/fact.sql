{{ config(materialized='table') }}

SELECT
    BOOKING_ID,
    LISTING_ID,
    HOST_ID,
    BOOKING_DATE,
    NIGHTS_BOOKED,
    BOOKING_AMOUNT,
    CLEANING_FEE,
    SERVICE_FEE,
    GROSS_BOOKING_VALUE,
    BOOKING_STATUS,
    CREATED_AT
FROM {{ ref('obt') }}