-- Analysis 1: Job application status aggregation
-- Examine the execution plan, memory usage and buffer activity.

EXPLAIN (ANALYZE, BUFFERS)
SELECT
    status,
    COUNT(*) AS application_count
FROM public.job_applications
GROUP BY status
ORDER BY application_count DESC;


-- Analysis 2: Filtering job applications by status
-- Check whether PostgreSQL uses the status index or a sequential scan.

EXPLAIN (ANALYZE, BUFFERS)
SELECT
    id,
    position_title,
    status,
    application_date
FROM public.job_applications
WHERE status = 'APPLIED';