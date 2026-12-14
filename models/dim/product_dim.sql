
{{ config(materialized='table') }}

SELECT
    PRODUCT_ID,
    PRODUCT_NAME,
    CATEGORY,
    SUBCATEGORY,
    BRAND,
    SUPPLIER_ID,
    UNIT_PRICE,
    COST_PRICE,
    STOCK_QUANTITY,
    REORDER_LEVEL,
    IS_ACTIVE,
    UNIT_PROFIT,

    CASE
        WHEN STOCK_QUANTITY <= REORDER_LEVEL
            THEN 'LOW STOCK'
        ELSE 'AVAILABLE'
    END AS STOCK_STATUS

FROM {{ ref('products_stg') }}
