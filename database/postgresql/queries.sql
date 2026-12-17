-- Query 1: Count job applications per company
-- Uses LEFT JOIN and GROUP BY to include companies
-- even when they have no job applications.

SELECT
    c.id AS company_id,
    c.name AS company_name,
    COUNT(ja.id) AS application_count
FROM public.companies c
         LEFT JOIN public.job_applications ja
                   ON ja.company_id = c.id
GROUP BY c.id, c.name
ORDER BY application_count DESC, c.name ASC
    LIMIT 20;


-- Query 2: Job application status distribution
-- Groups applications by status and counts each group.

SELECT
    status,
    COUNT(*) AS application_count
FROM public.job_applications
GROUP BY status
ORDER BY application_count DESC;