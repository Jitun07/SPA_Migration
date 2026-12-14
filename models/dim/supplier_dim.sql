{{ config(materialized='table') }}

SELECT *
FROM {{ ref('suppliers_stg') }}