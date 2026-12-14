
{{ config(materialized='view') }}

WITH source_data AS (

    SELECT *
    FROM {{ source('landing', 'customers') }}

),

cleaned_data AS (

    SELECT
        TRIM(CUSTOMER_ID) AS CUSTOMER_ID,
        INITCAP(TRIM(FIRST_NAME)) AS FIRST_NAME,
        INITCAP(TRIM(LAST_NAME)) AS LAST_NAME,
        LOWER(TRIM(EMAIL)) AS EMAIL,
        TRIM(PHONE) AS PHONE,
        INITCAP(TRIM(CITY)) AS CITY,
        INITCAP(TRIM(STATE)) AS STATE,
        POSTAL_CODE,
        COUNTRY,
        TRY_TO_DATE(SIGNUP_DATE) AS SIGNUP_DATE,
        UPPER(TRIM(CUSTOMER_SEGMENT)) AS CUSTOMER_SEGMENT

    FROM source_data

)

SELECT *
FROM cleaned_data
QUALIFY ROW_NUMBER() OVER (
    PARTITION BY CUSTOMER_ID
    ORDER BY CUSTOMER_ID
) = 1
