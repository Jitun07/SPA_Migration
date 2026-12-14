{{ config(materialized='table') }}

SELECT *
FROM {{ ref('dates_stg') }}