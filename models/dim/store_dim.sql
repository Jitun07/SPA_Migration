{{ config(materialized='table') }}

SELECT *
FROM {{ ref('stores_stg') }}