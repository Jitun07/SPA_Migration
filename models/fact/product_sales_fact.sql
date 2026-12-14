
{{ config(materialized='table') }}

SELECT
    o.ORDER_ID,
    oi.LINE_NUMBER,

    o.ORDER_DATE,
    o.ORDER_DATE_KEY,

    o.CUSTOMER_ID,
    o.STORE_ID,
    o.EMPLOYEE_ID,

    p.PRODUCT_ID,
    p.PRODUCT_NAME,
    p.CATEGORY,
    p.SUBCATEGORY,
    p.BRAND,

    p.SUPPLIER_ID,

    s.STORE_NAME,
    s.CITY AS STORE_CITY,

    e.FIRST_NAME || ' ' || e.LAST_NAME
        AS EMPLOYEE_NAME,

    d.YEAR,
    d.MONTH,
    d.MONTH_NAME,
    d.QUARTER,

    oi.QUANTITY,
    oi.UNIT_PRICE,
    oi.DISCOUNT_AMOUNT,
    oi.LINE_TOTAL,

    p.COST_PRICE * oi.QUANTITY
        AS TOTAL_PRODUCT_COST,

    oi.LINE_TOTAL -
        (p.COST_PRICE * oi.QUANTITY)
        AS GROSS_PROFIT,

    o.ORDER_STATUS,

    CASE
        WHEN o.ORDER_STATUS = 'DELIVERED'
        THEN oi.LINE_TOTAL
        ELSE 0
    END AS REVENUE

FROM {{ ref('orders_stg') }} o

INNER JOIN {{ ref('orderitems_stg') }} oi
    ON o.ORDER_ID = oi.ORDER_ID

LEFT JOIN {{ ref('product_dim') }} p
    ON oi.PRODUCT_ID = p.PRODUCT_ID

LEFT JOIN {{ ref('store_dim') }} s
    ON o.STORE_ID = s.STORE_ID

LEFT JOIN {{ ref('employee_dim') }} e
    ON o.EMPLOYEE_ID = e.EMPLOYEE_ID

LEFT JOIN {{ ref('date_dim') }} d
    ON o.ORDER_DATE_KEY = d.DATE_KEY
