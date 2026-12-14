
{{ config(materialized='table') }}

SELECT

    PRODUCT_ID,
    PRODUCT_NAME,
    CATEGORY,
    SUBCATEGORY,
    BRAND,
    SUPPLIER_ID,

    COUNT(DISTINCT ORDER_ID)
        AS TOTAL_ORDERS,

    SUM(
        CASE
            WHEN ORDER_STATUS = 'DELIVERED'
            THEN QUANTITY
            ELSE 0
        END
    ) AS TOTAL_QUANTITY_SOLD,

    SUM(REVENUE) AS TOTAL_REVENUE,

    SUM(
        CASE
            WHEN ORDER_STATUS = 'DELIVERED'
            THEN TOTAL_PRODUCT_COST
            ELSE 0
        END
    ) AS TOTAL_COST,

    SUM(
        CASE
            WHEN ORDER_STATUS = 'DELIVERED'
            THEN GROSS_PROFIT
            ELSE 0
        END
    ) AS TOTAL_PROFIT,

    AVG(
        CASE
            WHEN ORDER_STATUS = 'DELIVERED'
            THEN REVENUE
        END
    ) AS AVG_REVENUE_PER_LINE

FROM {{ ref('product_sales_fact') }}

GROUP BY
    PRODUCT_ID,
    PRODUCT_NAME,
    CATEGORY,
    SUBCATEGORY,
    BRAND,
    SUPPLIER_ID
