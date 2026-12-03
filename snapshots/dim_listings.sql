{% snapshot dim_listings %}

{{
    config(
      target_database='E_COMMERCE_PROJECT',
      target_schema='gold',
      unique_key='LISTING_ID',
      strategy='timestamp',
      updated_at='CREATED_AT'
    )
}}

SELECT *
FROM {{ ref('silver_listings') }}

{% endsnapshot %}