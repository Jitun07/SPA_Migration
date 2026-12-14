
{{ config(materialized='table') }}

WITH customer_orders AS (

    SELECT
        CUSTOMER_ID,

        COUNT(ORDER_ID) AS TOTAL_ORDERS,

        COUNT(
            CASE
                WHEN ORDER_STATUS = 'DELIVERED'
                THEN ORDER_ID
            END
        ) AS DELIVERED_ORDERS,

        COUNT(
            CASE
                WHEN ORDER_STATUS = 'CANCELLED'
                THEN ORDER_ID
            END
        ) AS CANCELLED_ORDERS,

        SUM(
            CASE
                WHEN ORDER_STATUS = 'DELIVERED'
                THEN ORDER_TOTAL
                ELSE 0
            END
        ) AS TOTAL_REVENUE,

        AVG(
            CASE
                WHEN ORDER_STATUS = 'DELIVERED'
                THEN ORDER_TOTAL
            END
        ) AS AVG_ORDER_VALUE,

        SUM(
            CASE
                WHEN ORDER_STATUS = 'DELIVERED'
                THEN TOTAL_QUANTITY
                ELSE 0
            END
        ) AS TOTAL_ITEMS_PURCHASED,

        MIN(ORDER_DATE) AS FIRST_ORDER_DATE,

        MAX(ORDER_DATE) AS LAST_ORDER_DATE

    FROM {{ ref('orders_fact') }}

    GROUP BY CUSTOMER_ID

)

SELECT
    c.CUSTOMER_ID,

    c.FIRST_NAME,
    c.LAST_NAME,

    c.FIRST_NAME || ' ' || c.LAST_NAME
        AS CUSTOMER_NAME,

    c.EMAIL,
    c.CITY,
    c.STATE,
    c.COUNTRY,
    c.CUSTOMER_SEGMENT,
    c.SIGNUP_DATE,

    COALESCE(o.TOTAL_ORDERS, 0) AS TOTAL_ORDERS,

    COALESCE(o.DELIVERED_ORDERS, 0)
        AS DELIVERED_ORDERS,

    COALESCE(o.CANCELLED_ORDERS, 0)
        AS CANCELLED_ORDERS,

    COALESCE(o.TOTAL_REVENUE, 0)
        AS TOTAL_REVENUE,

    COALESCE(o.AVG_ORDER_VALUE, 0)
        AS AVG_ORDER_VALUE,

    COALESCE(o.TOTAL_ITEMS_PURCHASED, 0)
        AS TOTAL_ITEMS_PURCHASED,

    o.FIRST_ORDER_DATE,
    o.LAST_ORDER_DATE

FROM {{ ref('customers_stg') }} c

LEFT JOIN customer_orders o
    ON c.CUSTOMER_ID = o.CUSTOMER_ID
