
{{ config(materialized='view') }}

SELECT
    DATE_KEY,
    TRY_TO_DATE(TO_VARCHAR(FULL_DATE)) AS FULL_DATE,
    DAY,
    MONTH,
    MONTH_NAME,
    QUARTER,
    YEAR,
    DAY_OF_WEEK,
    UPPER(TRIM(IS_WEEKEND)) AS IS_WEEKEND

FROM {{ source('landing', 'dates') }}

QUALIFY ROW_NUMBER() OVER (
    PARTITION BY DATE_KEY
    ORDER BY DATE_KEY
) = 1
