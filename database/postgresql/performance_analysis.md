# PostgreSQL Performance Analysis

## 1. Execution Plan Results

| Metric | Status Aggregation | Status Filtering |
|---|---|---|
| Table | job_applications | job_applications |
| Total Records | 122 | 122 |
| Scan Type | Sequential Scan | Sequential Scan |
| Result | 7 status groups | 18 matching records |
| Planning Time | 0.312 ms | 0.128 ms |
| Execution Time | 0.189 ms | 0.052 ms |
| Shared Buffer Hits | 4 | 4 |

## 2. Evaluation

I tested two queries using EXPLAIN ANALYZE to understand how PostgreSQL executes them. 
Both queries used Sequential Scan, even though an index exists on the status column.

This is reasonable because the table contains only 122 records. Reading the whole 
table can be faster than using an index for such a small dataset. The aggregation query 
also needs to process all records to calculate the status counts.

The results show that both queries work efficiently with the current data. However, 
they do not prove that the indexes improve performance. Testing with a larger dataset 
would be necessary to evaluate the benefits of indexing more accurately.