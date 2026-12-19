# job application tracker

A simple, single-table SQL database designed to help track job applications while practicing foundational SQL commands (`CREATE`, `INSERT`, `SELECT`, `UPDATE`, and `DELETE`).

## Table of Contents
- [Project Overview](#project-overview)
- [Database Schema](#database-schema)
- [Prerequisites](#prerequisites)
- [How to Run](#how-to-run)
- [Example Queries](#example-queries)
- [SQL Concepts Practiced](#sql-concepts-practiced)
- [Future Improvements](#future-improvements)

## Project Overview
This project stores all job application details in a single table called `job_applications`. It is built for beginners who want a practical, real-world dataset without the complexity of foreign keys, joins, or triggers.

## Database Schema

**Table:** `job_applications`

| Column | Data Type | Description |
| :--- | :--- | :--- |
| `id` | `INT` (Primary Key) | Unique identifier for each application |
| `company_name` | `VARCHAR(100)` (`NOT NULL`) | Name of the company you applied to |
| `job_title` | `VARCHAR(100)` (`NOT NULL`) | Title of the role |
| `location` | `VARCHAR(100)` | City, `Remote`, or `Hybrid` |
| `status` | `VARCHAR(30)` (Default: `'Applied'`) | Current stage (e.g., `Applied`, `Interview`, `Offer`, `Rejected`) |
| `date_applied` | `DATE` | Date the application was submitted (`YYYY-MM-DD`) |
| `notes` | `TEXT` | Extra details like recruiter feedback or follow-up reminders |

## Prerequisites
You can run this `.sql` script in any standard relational database tool, including:
- **DBeaver Community**
- **Visual Studio Code** (with an SQL extension)
- **SQL Server Management Studio (SSMS)**
- **SQLite**, **PostgreSQL**, or **MySQL**

## How to Run
1. Open your SQL client or editor and connect to your local database.
2. Save the SQL script as `job_tracker.sql`.
3. Run the `CREATE TABLE job_applications (...)` statement to create the table.
4. Run the `INSERT INTO job_applications (...)` statement to populate it with sample data.
5. Run any of the practice queries to view, filter, update, or delete records.

## Example Queries

**View all active applications:**
```sql
SELECT company_name, job_title, status
FROM job_applications
WHERE status IN ('Applied', 'Interview');
