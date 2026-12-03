{{ config(materialized='table') }}

{% set configs = [
    {
        "table": ref('bookings'),
        "columns": [
            "SILVER_bookings.BOOKING_ID",
            "SILVER_bookings.LISTING_ID",
            "SILVER_bookings.BOOKING_DATE",
            "SILVER_bookings.NIGHTS_BOOKED",
            "SILVER_bookings.BOOKING_AMOUNT",
            "SILVER_bookings.CLEANING_FEE",
            "SILVER_bookings.SERVICE_FEE",
            "SILVER_bookings.GROSS_BOOKING_VALUE",
            "SILVER_bookings.BOOKING_STATUS",
            "SILVER_bookings.CREATED_AT"
        ],
        "alias": "SILVER_bookings",
        "join_condition": ""
    },
    {
        "table": ref('listings'),
        "columns": [
            "SILVER_listings.HOST_ID",
            "SILVER_listings.CITY",
            "SILVER_listings.COUNTRY",
            "SILVER_listings.PROPERTY_TYPE",
            "SILVER_listings.ROOM_TYPE",
            "SILVER_listings.ACCOMMODATES",
            "SILVER_listings.PRICE_PER_NIGHT",
            "SILVER_listings.PRICE_TIER"
        ],
        "alias": "SILVER_listings",
        "join_condition": "SILVER_bookings.LISTING_ID = SILVER_listings.LISTING_ID"
    },
    {
        "table": ref('hosts'),
        "columns": [
            "SILVER_hosts.HOST_NAME",
            "SILVER_hosts.HOST_SINCE",
            "SILVER_hosts.IS_SUPERHOST",
            "SILVER_hosts.RESPONSE_RATE",
            "SILVER_hosts.RESPONSE_RATE_TIER"
        ],
        "alias": "SILVER_hosts",
        "join_condition": "SILVER_listings.HOST_ID = SILVER_hosts.HOST_ID"
    }
] %}

SELECT
    {% for cfg in configs %}
        {% for col in cfg['columns'] %}
            {{ col }}{% if not (loop.last and cfg == configs[-1]) %},{% endif %}
        {% endfor %}
    {% endfor %}
FROM {{ configs[0]['table'] }} AS {{ configs[0]['alias'] }}
{% for cfg in configs[1:] %}
    LEFT JOIN {{ cfg['table'] }} AS {{ cfg['alias'] }}
        ON {{ cfg['join_condition'] }}
{% endfor %}