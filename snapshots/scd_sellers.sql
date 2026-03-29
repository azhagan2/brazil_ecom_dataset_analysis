-- Type 2 SCD: Sellers (from olist_sellers_dataset)
{% snapshot scd_sellers %}
{{
    config(
      target_schema='gold',
      unique_key='seller_id',
      strategy='check',
      check_cols=['seller_zip_code_prefix', 'seller_city', 'seller_state'],
    )
}}
select
    "seller_id" as seller_id,
    "seller_zip_code_prefix" as seller_zip_code_prefix,
    "seller_city" as seller_city,
    "seller_state" as seller_state
from {{ source('raw', 'olist_sellers_dataset') }}
{% endsnapshot %}

