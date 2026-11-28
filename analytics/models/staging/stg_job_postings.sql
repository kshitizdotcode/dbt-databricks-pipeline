with source as (
    SELECT *
    FROM {{ source('jobs', 'raw_job_postings') }}
    where error IS NOT TRUE
),

cleaned as (
    select
        job_id,
        job_title,
        TRIM(company_name) as company_name,
        job_location,
        REGEXP_REPLACE(job_via, '^via ', '') AS source_platform,
        job_posted_at,
        job_salary,
        job_schedule_type,
        job_work_from_home,
        job_extensions_raw,
        search_time AS searched_at,
        search_date,
        search_term,
        search_location
    FROM source
)

SELECT *
FROM cleaned
