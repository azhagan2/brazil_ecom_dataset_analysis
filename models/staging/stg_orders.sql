
with source as (

    select * from {{ source('raw', 'olist_orders_dataset') }}

),

renamed as (

    select
        "order_id",
        "customer_id",
        "order_status",
        "order_purchase_timestamp",
        "order_approved_at",
        "order_delivered_carrier_date" as delivered_carrier_date,
        "order_delivered_customer_date" as actual_delivered_date,
        "order_estimated_delivery_date" as estimated_delivery_date

    from source

)

select * from renamed
