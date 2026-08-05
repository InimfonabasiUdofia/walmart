{% set configs =[
    {
        "table_name": "complete.silver_t.orders_t",
        "columns": """
                        o.order_id,
                        o.store_id,
                        o.order_timestamp,
                        o.payment_method,
                        o.order_status,
                        o.total_amount,
                        o.created_timestamp AS order_created_timestamp,
                        o.updated_timestamp AS order_updated_timestamp,
                        o.is_active AS order_is_active,
                        o.processed_at AS order_processed_at,
                        current_timestamp() AS obt_b_processed_at

        """,
        "alias": "o",
    }
]%}