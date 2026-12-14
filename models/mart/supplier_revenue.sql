
{{ config(materialized='table') }}

SELECT
    r.SUPPLIER_ID,
    s.SUPPLIER_NAME,
    s.CITY,
    s.STATE,
    s.SUPPLIER_STATUS,

    COUNT(DISTINCT r.PRODUCT_ID)
        AS TOTAL_PRODUCTS,

    SUM(r.TOTAL_ORDERS)
        AS TOTAL_PRODUCT_ORDER_COUNTS,

    SUM(r.TOTAL_QUANTITY_SOLD)
        AS TOTAL_QUANTITY_SOLD,

    SUM(r.TOTAL_REVENUE)
        AS TOTAL_REVENUE,

    SUM(r.TOTAL_COST)
        AS TOTAL_COST,

    SUM(r.TOTAL_PROFIT)
        AS TOTAL_PROFIT

FROM {{ ref('product_revenue') }} r

LEFT JOIN {{ ref('supplier_dim') }} s
    ON r.SUPPLIER_ID = s.SUPPLIER_ID

GROUP BY
    r.SUPPLIER_ID,
    s.SUPPLIER_NAME,
    s.CITY,
    s.STATE,
    s.SUPPLIER_STATUS
