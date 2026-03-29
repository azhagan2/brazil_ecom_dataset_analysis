-- Type 2 SCD: customers (from olist_customers_dataset)
{% snapshot scd_customers %}
{{
    config(
      target_schema='gold',
      unique_key='customer_id',
      strategy='check',
      check_cols=['customer_id', 'customer_unique_id', 'customer_zip_code_prefix', 'customer_city','customer_state'],
    )
}}
select
    "customer_id" as customer_id,
    "customer_unique_id" as customer_unique_id,
    "customer_zip_code_prefix" as customer_zip_code_prefix,
    "customer_city" as customer_city,
    "customer_state" as customer_state
from {{ source('raw', 'olist_customers_dataset') }}
{% endsnapshot %}

