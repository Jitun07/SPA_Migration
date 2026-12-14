
{{ config(materialized='table') }}

WITH order_items_agg AS (

    SELECT
        ORDER_ID,

        COUNT(*) AS TOTAL_ORDER_LINES,

        SUM(QUANTITY) AS TOTAL_QUANTITY,

        SUM(LINE_TOTAL) AS TOTAL_ITEM_REVENUE,

        SUM(DISCOUNT_AMOUNT) AS TOTAL_DISCOUNT

    FROM {{ ref('orderitems_stg') }}

    GROUP BY ORDER_ID

),

final AS (

    SELECT
        o.ORDER_ID,
        o.ORDER_DATE,
        o.ORDER_DATE_KEY,

        o.CUSTOMER_ID,
        o.STORE_ID,
        o.EMPLOYEE_ID,

        o.ORDER_STATUS,
        o.PAYMENT_METHOD,

        o.SUBTOTAL,
        o.TAX_AMOUNT,
        o.SHIPPING_AMOUNT,
        o.ORDER_TOTAL,
        o.CURRENCY,

        COALESCE(i.TOTAL_ORDER_LINES, 0)
            AS TOTAL_ORDER_LINES,

        COALESCE(i.TOTAL_QUANTITY, 0)
            AS TOTAL_QUANTITY,

        COALESCE(i.TOTAL_ITEM_REVENUE, 0)
            AS TOTAL_ITEM_REVENUE,

        COALESCE(i.TOTAL_DISCOUNT, 0)
            AS TOTAL_DISCOUNT

    FROM {{ ref('orders_stg') }} o

    LEFT JOIN order_items_agg i
        ON o.ORDER_ID = i.ORDER_ID

)

SELECT *
FROM final
