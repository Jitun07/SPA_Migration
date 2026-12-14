{{ config(materialized='table') }}

SELECT *
FROM {{ ref('employees_stg') }}