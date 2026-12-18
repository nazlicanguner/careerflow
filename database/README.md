# CareerFlow — M605 Advanced Databases

## 1. Database Architecture

CareerFlow uses two databases for different purposes.

PostgreSQL stores the main application data in four related tables:
companies, job_applications, interviews and follow_up_tasks.

MongoDB stores activity logs in the activity_logs collection.
These logs record actions performed on application entities.

PostgreSQL manages relationships using foreign keys.
MongoDB logs use entityType and entityId to identify related records.
There are no database-enforced foreign keys between PostgreSQL and MongoDB.
The PostgreSQL entity relationships and normalization principles are documented in the [ER Diagram and Data Model](../docs/DATA_MODEL.md).

## 2. PostgreSQL Implementation

### Schema and Constraints

[PostgreSQL Schema](postgresql/careerflow_schema.sql)

### SQL Queries
~~~~
[SQL Queries](postgresql/queries.sql)

[PostgreSQL CRUD Queries](postgresql/crud_queries.sql)

### Performance Analysis

[Performance Analysis SQL](postgresql/performance_analysis.sql)

[Performance Analysis Results](postgresql/performance_analysis.md)

## 3. MongoDB Implementation

### Document Model

[MongoDB Data Model](mongodb/data_model.md)

### CRUD and Aggregation Queries

[MongoDB Queries](mongodb/queries.js)

### Indexes

The MongoDB index design is explained in the [Data Model Documentation](mongodb/data_model.md).

## 4. Sample Data

The DemoDataSeeder class generates sample records for testing.

The initial seed is designed to create:
- 120 companies
- 120 job applications
- 110 interviews
- 130 follow-up tasks
- 240 MongoDB activity logs

During verification on 17 December 2026, the databases contained:

| Database | Table / Collection | Records |
|---|---|---:|
| PostgreSQL | companies | 122 |
| PostgreSQL | job_applications | 122 |
| PostgreSQL | interviews | 111 |
| PostgreSQL | follow_up_tasks | 132 |
| MongoDB | activity_logs | 256 |

The current seeder skips the entire process when at least
100 companies already exist. This means it does not independently
check whether the other tables or MongoDB collection need data.

## 5. How to Run and Verify

1. Configure the Spring Boot application to connect to PostgreSQL
   (careerflow_db) and MongoDB (careerflow_logs).

2. Start the backend using IntelliJ IDEA.

3. Open pgAdmin and run the SQL queries in
   [queries.sql](postgresql/queries.sql).

4. Run [performance_analysis.sql](postgresql/performance_analysis.sql)
   in pgAdmin to inspect the execution plans.

5. Use [crud_queries.sql](postgresql/crud_queries.sql)
   to verify SQL CRUD operations. The test uses a transaction
   and ends with ROLLBACK.

6. Open MongoDB Compass Shell and run
   [queries.js](mongodb/queries.js) to check MongoDB
   aggregation and CRUD operations.

The PostgreSQL schema export is available in
[careerflow_schema.sql](postgresql/careerflow_schema.sql).
It is provided as a schema reference and should not be
executed directly against an existing database.

The backend was successfully compiled with Java 21
using Maven on 17 December 2026.

## 6. Limitations

- PostgreSQL and MongoDB do not share database-enforced
  foreign key constraints.

- The current seeder checks only the number of companies
  before deciding whether to generate sample data.

- The entity ID mapping in DemoDataSeeder was corrected.
  This change applies to newly generated logs; it does not
  automatically update existing MongoDB documents.

- The performance analysis uses a small dataset.
  PostgreSQL may prefer Sequential Scan even when an
  index exists. The results do not prove that the indexes
  improve query execution time.

- A complete fresh-installation test has not yet been
  performed.

## Video Demonstration

[CareerFlow M605 Project Demonstration](https://youtu.be/kbKORYZnZfE)