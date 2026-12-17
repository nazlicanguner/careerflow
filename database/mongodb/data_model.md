# MongoDB Activity Log Data Model

## 1. Document Structure

The activity logs are stored in the `careerflow_logs` database,
inside the `activity_logs` collection.

| Field | Java Type | Description |
|---|---|---|
| id | String | Unique document identifier |
| entityType | Enum | Type of entity affected |
| entityId | Long | ID of the related entity |
| action | Enum | CREATED, UPDATED or DELETED |
| message | String | Description of the activity |
| occurredAt | LocalDateTime | Time of the activity |

## 2. Embedding vs Referencing

I used referencing instead of storing the full company or job application data 
in MongoDB. Each activity log stores the entity type and ID, while the main data 
stays in PostgreSQL.

This avoids storing the same data in both databases. It also allows us to keep 
the activity history even if the original record is deleted.

The `entityId` is a logical reference, not a foreign key, so MongoDB does not 
check whether the related PostgreSQL record exists.

## 3. Index Design

MongoDB automatically creates the `_id` index to identify each document. 
I also used `@Indexed` in the Java class for `entityType`, `entityId` and 
`occurredAt`.

These indexes are designed to support filtering logs by entity type, finding 
records by ID and searching by date. All three are ascending indexes.

I verified that the indexes exist in MongoDB Compass. However, I have not measured 
their performance improvement, so I cannot say that they make the queries faster.

## 4. Limitations

One limitation is that MongoDB cannot check whether an `entityId` exists in PostgreSQL 
because there is no foreign key between the two databases.

I also found an issue in `DemoDataSeeder`. It uses job application IDs for all 
activity types, so some sample logs may reference the wrong entity.

Another limitation is that PostgreSQL and MongoDB do not share a single transaction. 
If a database operation fails, there is a risk of inconsistent data between the two 
systems.

These issues should be addressed to make the system more reliable.