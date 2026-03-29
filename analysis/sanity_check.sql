{# select * from {{ source('raw', 'olist_customers_dataset') }} #}

{{ codegen.generate_base_model(
    source_name='raw',
    table_name='product_category_name_translation',
) }}