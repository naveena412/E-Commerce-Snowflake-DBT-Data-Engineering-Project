{% snapshot dim_hosts %}

{{
    config(
      target_database='E_COMMERCE_PROJECT',
      target_schema='gold',
      unique_key='HOST_ID',
      strategy='timestamp',
      updated_at='CREATED_AT'
    )
}}

SELECT *
FROM {{ ref('silver_hosts') }}

{% endsnapshot %}