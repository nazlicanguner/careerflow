# CareerFlow - Data Model

## Overview

CareerFlow stores job-search data through four main entities:

- Company
- JobApplication
- Interview
- FollowUpTask

## Relationships

- One Company can have many JobApplications.
- One JobApplication belongs to one Company.
- One JobApplication can have many Interviews.
- One JobApplication can have many FollowUpTasks.

## Entity Relationship Diagram

```mermaid
erDiagram
    companies ||--o{ job_applications : has
    job_applications ||--o{ interviews : includes
    job_applications ||--o{ follow_up_tasks : has

    companies {
        bigint id PK
    }

    job_applications {
        bigint id PK
        bigint company_id FK
    }

    interviews {
        bigint id PK
        bigint job_application_id FK
        integer stage_number
    }

    follow_up_tasks {
        bigint id PK
        bigint job_application_id FK
    }
```
## Normalization

The PostgreSQL design follows relational normalization principles.

- **1NF:** Each table stores individual records, and each field contains a single value. Interviews and follow-up tasks are stored in separate tables instead of lists inside a job application.

- **2NF:** Each table has a single-column primary key (`id`). Therefore, there are no partial dependencies on a composite primary key.

- **3NF:** Company information is stored separately in the `companies` table. Job applications reference companies through `company_id` instead of repeating company details. This reduces data duplication.

## Application Status and Interview Stages

A JobApplication stores the overall current status of an application:

- SAVED
- APPLIED
- SCREENING
- INTERVIEWING
- OFFER
- REJECTED
- WITHDRAWN

Interview stages are stored as separate Interview records. This preserves the history of multi-stage hiring processes.

Each Interview record has its own outcome:

- PENDING
- PASSED
- FAILED
- CANCELLED

For example, one application can contain:

1. HR Interview — PASSED
2. Technical Interview — PASSED
3. Final Interview — PENDING

## Entity: Company

| Field | Purpose | Required |
|---|---|---|
| id | Unique identifier for the company | Yes |
| name | Company name | Yes |
| industry | Company industry or business sector | No |
| location | Main office or relevant location | No |
| website | Company website URL | No |
| notes | Personal notes about the company | No |
| createdAt | Date and time when the record was created | Yes |
| updatedAt | Date and time when the record was last updated | Yes |

## Data Integrity Rules

- A Company cannot be deleted if it has related JobApplication records.
- The system returns a clear error message when this deletion is attempted.
- A JobApplication must be linked to an existing Company.
- A JobApplication cannot be created without a positionTitle and status.
- Deleting a JobApplication also deletes its related Interview and FollowUpTask records.
- The user must confirm this destructive action before the deletion is completed.
- An Interview must be linked to an existing JobApplication.
- The stageNumber must be unique within the same JobApplication.
- Updating an Interview outcome does not automatically update the JobApplication status.
- A FollowUpTask must be linked to an existing JobApplication.
- - A FollowUpTask status must be either PENDING or COMPLETED. PostgreSQL enforces this rule using a CHECK constraint.

## Entity: JobApplication

| Field | Purpose | Required |
|---|---|---|
| id | Unique identifier for the job application | Yes |
| companyId | Identifier of the related Company | Yes |
| positionTitle | Title of the role being applied for | Yes |
| status | Current overall application status | Yes |
| applicationDate | Date when the application was submitted | No |
| source | Where the job opportunity was found | No |
| jobUrl | URL of the job advertisement | No |
| location | Location specified for the role | No |
| workMode | On-site, hybrid, or remote working mode | No |
| notes | Personal notes about the application | No |
| createdAt | Date and time when the record was created | Yes |
| updatedAt | Date and time when the record was last updated | Yes |

## Controlled Values

### JobApplication Status

The status field must use one of the application statuses defined above.

### Work Mode

The workMode field can use one of the following values:

- ONSITE
- HYBRID
- REMOTE

### Application Source

The source field is optional free text, for example LinkedIn, Indeed, StepStone, company website, or referral.

### Interview Type

The interviewType field can use one of the following values:

- ONLINE
- ONSITE
- PHONE
- OTHER

## Entity: Interview

| Field | Purpose | Required |
|---|---|---|
| id | Unique identifier for the interview | Yes |
| jobApplicationId | Identifier of the related JobApplication | Yes |
| stageNumber | Order of the interview stage in the hiring process | Yes |
| stageName | Name of the interview stage | Yes |
| scheduledAt | Date and time of the interview | Yes |
| interviewType | Format of the interview | Yes |
| outcome | Current or final outcome of the interview | Yes |
| notes | Personal preparation, feedback, or follow-up notes | No |
| createdAt | Date and time when the record was created | Yes |
| updatedAt | Date and time when the record was last updated | Yes |

## Entity: FollowUpTask

| Field | Purpose | Required |
|---|---|---|
| id | Unique identifier for the follow-up task | Yes |
| jobApplicationId | Identifier of the related JobApplication | Yes |
| title | Short description of the task | Yes |
| dueDate | Optional deadline for the task | No |
| status | Current task status: PENDING or COMPLETED | Yes |
| notes | Additional notes about the task | No |
| createdAt | Date and time when the record was created | Yes |
| updatedAt | Date and time when the record was last updated | Yes |