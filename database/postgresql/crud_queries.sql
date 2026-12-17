BEGIN;

-- CREATE: Insert a temporary company
INSERT INTO public.companies
(id, name, industry, location, created_at, updated_at)
VALUES
    (-999999, 'M605 CRUD Test', 'Software', 'Berlin',
     CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- READ: Retrieve the company
SELECT *
FROM public.companies
WHERE id = -999999;

-- UPDATE: Change the location
UPDATE public.companies
SET location = 'Munich',
    updated_at = CURRENT_TIMESTAMP
WHERE id = -999999;

-- Verify the update
SELECT *
FROM public.companies
WHERE id = -999999;

-- DELETE: Remove the test company
DELETE FROM public.companies
WHERE id = -999999;

-- Undo all changes
ROLLBACK;