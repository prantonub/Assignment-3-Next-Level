
# EventHive – Database Design & SQL Queries

A PostgreSQL database design project for an event booking management system.

**Database:** PostgreSQL  
**Diagram Tool:** draw.io

---

## Project Overview

EventHive is a database design project based on an event booking management system. The system is designed to manage users, events, and ticket bookings through a relational database.

The main objectives of this assignment are to design an Entity Relationship Diagram (ERD), implement a relational database using PostgreSQL, establish relationships between tables, and retrieve information using SQL queries.

## Database Structure

The database consists of three main tables:

| Table | Description |
|---|---|
| `USERS` | Stores user information. Users can organize events and make bookings. |
| `EVENTS` | Stores event information and identifies the user who organizes each event. |
| `BOOKINGS` | Stores booking information and connects users with the events they book. |

### Table Relationships

The database contains the following relationships:

**1. USERS → EVENTS (One-to-Many)**

One user can organize multiple events, but each event belongs to one organizer.

**2. USERS → BOOKINGS (One-to-Many)**

One user can make multiple bookings, but each booking belongs to one user.

**3. EVENTS → BOOKINGS (One-to-Many)**

One event can receive multiple bookings, but each booking belongs to one event.

### Keys and Constraints

- **Primary Key (PK):** Uniquely identifies each record in a table.
- **Foreign Key (FK):** Connects related tables and maintains referential integrity.
- **Constraints:** Maintain data accuracy and consistency.

The `EVENTS` table references `USERS`, while the `BOOKINGS` table references both `USERS` and `EVENTS`.

---

## Entity Relationship Diagram (ERD)

The ERD illustrates the database structure and relationships between the three tables.

It includes:

- All three database tables.
- Primary keys (PK) and foreign keys (FK).
- One-to-many relationships.
- Relevant database constraints.

The diagram was created manually using **draw.io**.

---

## SQL Queries

The `queries.sql` file contains all four SQL queries required by the assignment.

Each query is written in the specified order and clearly labeled for easy identification.

| Query | Description |
|---|---|
| Query 1 | Retrieve complete booking history with attendee and event details. |
| Query 2 | Find events that have never received any bookings. |
| Query 3 | Find available technology events starting from the specified date and time. |
| Query 4 | Calculate confirmed bookings, tickets sold, and total revenue for qualifying events. |

All queries follow PostgreSQL syntax and the required column aliases and sorting rules specified in the assignment.

---

## Technologies Used

- **PostgreSQL** – Relational database management system.
- **SQL** – Database creation and data retrieval.
- **draw.io** – Entity Relationship Diagram design.

---

## Project Structure

```text
EventHive/
│
├── README.md
├── queries.sql
└── ERD.png
```

---

## How to Run the Queries

1. Install and open PostgreSQL.
2. Create a new database for EventHive.
3. Create the required tables according to the assignment schema.
4. Insert the sample data provided in `QUERY.md`.
5. Open `queries.sql` using a PostgreSQL-compatible SQL editor.
6. Execute the four queries in the specified order.
7. Compare the results with the expected outputs in `QUERY.md`.

---

## Learning Outcomes

Through this assignment, I practiced:

- Designing relational database structures.
- Identifying primary and foreign keys.
- Understanding one-to-many relationships.
- Maintaining referential integrity.
- Writing and executing PostgreSQL queries.
- Retrieving data from multiple related tables.

---

## Assignment Submission

The final submission includes three publicly accessible links:

1. **GitHub Repository** https://github.com/prantonub/Assignment-3-Next-Level
2. **ERD**  https://tinyurl.com/3xbe9mrj
3. **Viva Video** https://youtu.be/6xlhft7JaK8?si=ALG7MafT-VaU0XAG