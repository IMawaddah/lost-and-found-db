# Lost and Found Database 🎒

A relational database design for a university **Lost and Found** system (`UQU_LostAndFound_DB`). Users report lost items and register found items, staff members approve and verify the reports, and confirmed matches are recorded so items can be returned to their owners.

## Project structure

```
lost-and-found-db/
├── sql/
│   ├── 01_schema.sql        # database and tables (PK, FK, UNIQUE, NOT NULL, CHECK)
│   ├── 02_seed_data.sql     # sample data, 5 rows per table
│   ├── 03_queries.sql       # example queries 1-6
│   └── 04_view.sql          # query 7: the Unmatched_Approved_Lost_Items view
├── docs/
│   ├── Requirements_and_Schema.pdf
│   └── diagrams/            # ER diagram and relational schema (.drawio + .png)
├── results/
│   └── query_outputs.txt    # output of every query on the sample data
└── README.md
```

## Design

| File | Content |
|---|---|
| [`docs/Requirements_and_Schema.pdf`](docs/Requirements_and_Schema.pdf) | Project scenario (requirements), ER diagram and relational schema |
| [`docs/diagrams/ERD.drawio`](docs/diagrams/ERD.drawio) | ER diagram source (draw.io) |
| [`docs/diagrams/Relational_Schema.drawio`](docs/diagrams/Relational_Schema.drawio) | Relational schema source (draw.io) |

### ER diagram

![ER diagram](docs/diagrams/ERD.png)

### Relational schema

![Relational schema](docs/diagrams/Relational_Schema.png)

## Entities

| Table | Purpose |
|---|---|
| `Staff` | Staff members who approve lost reports, verify found items and confirm matches |
| `User` | People who report lost items or register found items |
| `User_Role` | Junction table giving each user one or more roles (`Reporter`, `Registrar`), with a composite primary key `(User_ID, Role)` |
| `Lost_Item` | Items reported as lost (status: `Reported`, `Approved`, `Matched`) |
| `Found_Item` | Items registered as found (status: `Registered`, `Verified`, `Matched`) |
| `Match_Record` | A lost item matched with a found item, confirmed by a staff member (status: `Confirmed` or `Pending`) |

### Relationships

- A user can report many lost items and register many found items (one-to-many).
- A user can have several roles and a role can belong to several users (many-to-many through `User_Role`).
- A staff member can approve lost items, verify found items and confirm matches (all optional until the review happens).
- Each lost item and each found item can appear in at most one match record (`UNIQUE` foreign keys in `Match_Record`).

### Integrity rules

- `CHECK` constraints restrict roles and statuses to the valid workflow values.
- `UNIQUE` and `NOT NULL` constraints on emails and required fields.
- `ON DELETE CASCADE` from `User` to `User_Role`.

## Included queries

[`sql/02_seed_data.sql`](sql/02_seed_data.sql) adds sample data (5 rows per table). [`sql/03_queries.sql`](sql/03_queries.sql) and [`sql/04_view.sql`](sql/04_view.sql) hold seven example queries:

1. Lost items reported in November
2. Names and emails of users with the `Reporter` role
3. Number of approved lost items per staff member, only for staff with more than one approval (`GROUP BY` / `HAVING`)
4. Average number of days between finding an item and confirming its match
5. Confirmed matches with the lost item, the reporter and the staff member (multi-table join)
6. Staff who verified a found item that is not part of a confirmed match (nested subquery)
7. A view, `Unmatched_Approved_Lost_Items`, listing approved lost items that are still waiting for a confirmed match

## Results

Output of the queries on the sample data, from running the four files in order on MySQL 8.4.3. The full console output is in [`results/query_outputs.txt`](results/query_outputs.txt).

**Query 1: lost items reported in November** (4 rows)

| Item_Name | Location_Lost | Date_Lost |
|---|---|---|
| Blue Bag | Library 1st floor | 2025-11-01 |
| ID Card | Cafeteria | 2025-11-05 |
| Black Umbrella | Gate 1 main entrance | 2025-11-08 |
| Flash Drive | Computer Lab C | 2025-11-10 |

**Query 2: users with the `Reporter` role** (3 rows)

| Name | Email |
|---|---|
| Taylor Brooks | taylor.brooks@student.example.edu |
| Jordan Lee | jordan.lee@student.example.edu |
| Riley Chen | riley.chen@example.edu |

**Query 3: staff with more than one approved lost item** (1 row)

| Staff_Name | Approved_Reports_Count |
|---|---|
| Alex Morgan | 2 |

**Query 4: average days from finding an item to its confirmed match** (1 row)

| Average_Days_To_Match |
|---|
| 1.0000 |

**Query 5: confirmed matches** (3 rows)

| Match_ID | Lost_Item_Name | Reported_By_User | Match_Confirmed_By_Staff | Match_Date |
|---|---|---|---|---|
| 501 | Blue Bag | Taylor Brooks | Alex Morgan | 2025-11-03 |
| 502 | ID Card | Jordan Lee | Sam Carter | 2025-11-06 |
| 503 | Glasses | Riley Chen | Drew Hayes | 2025-10-28 |

**Query 6: staff who verified a found item that has no confirmed match** (1 row)

| Staff_Name |
|---|
| Drew Hayes |

**Query 7: `Unmatched_Approved_Lost_Items` view** (1 row)

| Item_ID | Item_Name | Description | Location_Lost | Date_Lost |
|---|---|---|---|---|
| 305 | Flash Drive | 8GB USB drive, blue | Computer Lab C | 2025-11-10 |

## How to run

Requires MySQL 8 or MariaDB.

Run the files in order (`01_schema.sql` creates the `UQU_LostAndFound_DB` database, so run it once on a server that does not have it yet):

```bash
cd sql
cat 01_schema.sql 02_seed_data.sql 03_queries.sql 04_view.sql | mysql -u <your_user> -p
```

Or open the four files in MySQL Workbench and run them one after another.

A GitHub Actions workflow (`.github/workflows/sql.yml`) runs all four files on a fresh MySQL 8.4 server on every push, so a broken script is caught straight away.

## Tech

MySQL, SQL (DDL, DML, joins, subqueries, aggregation, views).
