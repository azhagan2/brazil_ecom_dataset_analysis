

with source as (

    select * from {{ source('raw', 'olist_order_payments_dataset') }}

),

renamed as (

    select
        "order_id" as order_id,
        "payment_sequential" as payment_sequential,
        "payment_type" as payment_type,
        "payment_installments" as payment_installments,
        "payment_value" as payment_value
    from source

)

select * from renamed
