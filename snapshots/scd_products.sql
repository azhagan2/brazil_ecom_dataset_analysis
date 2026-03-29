-- Type 2 SCD: Products (from olist_products_dataset)
{% snapshot scd_products %}
{{
    config(
      target_schema='gold',
      unique_key='product_id',
      strategy='check',
      check_cols=['product_id', 'product_category_name', 'product_name_lenght', 'product_description_lenght', 'product_photos_qty', 'product_weight_g', 'product_length_cm', 'product_height_cm', 'product_width_cm'],
    )
}}
select
    "product_id" as product_id,
    "product_category_name" as product_category_name,
    "product_name_lenght" as product_name_length,
    "product_description_lenght" as product_description_length,
    "product_photos_qty" as product_photos_qty, 
    "product_weight_g" as product_weight_g,
    "product_length_cm" as product_length_cm,
    "product_height_cm" as product_height_cm,
    "product_width_cm" as product_width_cm
from {{ source('raw', 'olist_products_dataset') }}
{% endsnapshot %}



