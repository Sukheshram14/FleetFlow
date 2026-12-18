# FleetFlow – Vehicle Rental and Logistics Management System

## 1. Project Overview

**FleetFlow** is a Vehicle Rental and Logistics Management System developed as part of the Hexaware case study.

The system is designed to help a vehicle rental company manage its fleet across multiple branches, customers, vehicle rentals, maintenance records and invoices.

The project uses Python for domain modelling and Microsoft SQL Server for relational database management.

## 2. Technology Stack

| Component | Technology |
|---|---|
| Programming Language | Python |
| Database Management System | Microsoft SQL Server |
| Database Tool | SQL Server Management Studio (SSMS) |
| Database Language | SQL |
| Version Control | Git and GitHub |
| Documentation | Markdown, PDF and DOCX |
| Diagrams | Mermaid |

## 3. Project Structure

```text
Implement_Case_Study/
│
├── dao/
│   └── __init__.py
│
├── dbms/
│   ├── mysql/
│   │   ├── sample_data.sql
│   │   └── schema.sql
│   │
│   └── sql_server/
│       ├── data_sqlserver.sql
│       ├── sample_data_sqlserver.sql
│       ├── schema_sqlserver.sql
│       └── verify_sqlserver.sql
│
├── entity/
│   ├── __init__.py
│   ├── branch.py
│   ├── car.py
│   ├── customer.py
│   ├── invoice.py
│   ├── maintenance_log.py
│   ├── rental.py
│   ├── rental_operations.py
│   ├── van.py
│   └── vehicle.py
│
├── exception/
│   └── __init__.py
│
├── main/
│   ├── __init__.py
│   └── domain_demo.py
│
├── tests/
│   └── __init__.py
│
├── util/
│   └── __init__.py
│
├── .gitignore
├── er_diagram.png
├── README.md
└── requirements.txt
```

## 4. Database Design

The FleetFlow database is implemented using Microsoft SQL Server.

**Database name:** `FleetFlowDB`

The database consists of six main tables:

| Table | Description |
|---|---|
| Branche | Stores branch information |
| Vehicle | Stores vehicle details and availability |
| Customer | Stores customer information |
| Rental | Stores vehicle rental transactions |
| MaintenanceLog | Stores vehicle maintenance records |
| Invoice | Stores rental billing information |

### Entity Relationships

The database contains the following relationships:

1. **Vehicle – Rental:** One vehicle can have multiple rental records.
2. **Customer – Rental:** One customer can have multiple rental records.
3. **Vehicle – MaintenanceLog:** One vehicle can have multiple maintenance records.
4. **Rental – Invoice:** One rental can have multiple invoices.
5. **Branche – Vehicle:** One branch can have multiple vehicles. This is an additional design assumption based on the case study's branch and fleet management requirements.

The Entity Relationship Diagram is available in `er_diagram.png`.
![alt text](er_diagram.gif)

## 5. Database Implementation

SQL Server scripts are located in:

`dbms/sql_server/`

| File | Purpose |
|---|---|
| `schema_sqlserver.sql` | Creates the database tables and constraints |
| `sample_data_sqlserver.sql` | Inserts initial sample records |
| `data_sqlserver.sql` | Additional data script |
| `verify_sqlserver.sql` | Contains database verification queries and tests |

### Database Setup

**Prerequisites:**

- Microsoft SQL Server
- SQL Server Management Studio (SSMS)

**Step 1: Create the database schema**

Open SSMS, connect to your SQL Server instance and execute:

`dbms/sql_server/schema_sqlserver.sql`

**Step 2: Insert sample data**

Execute:

`dbms/sql_server/sample_data_sqlserver.sql`

If additional records are required, review `data_sqlserver.sql` before executing it. Check for duplicate inserts before rerunning seed scripts.

**Step 3: Verify the database**

Execute:

`dbms/sql_server/verify_sqlserver.sql`

Review the table records, relationships, constraints and default values.

### Database Constraints

The implementation includes:

- Primary key constraints.
- Foreign key constraints.
- UNIQUE constraints for vehicle plate numbers and customer license numbers.
- CHECK constraint for non-negative rental daily rates.
- NOT NULL constraints for required columns.
- DEFAULT constraints for vehicle mileage, vehicle status and invoice late fees.

## 6. Python Domain Model

Python entity classes are maintained in the `entity/` package.

The domain model includes:

| Class | Responsibility |
|---|---|
| Vehicle | Abstract base class for vehicles |
| Car | Represents car vehicles |
| Van | Represents van vehicles |
| Branch | Manages branch fleet operations |
| Customer | Manages customer details and license validation |
| Rental | Handles rental operations |
| MaintenanceLog | Represents vehicle maintenance records |
| Invoice | Handles invoice information |
| IRentalOperations | Defines the rental operations interface |

### Object-Oriented Programming Concepts

The implementation demonstrates:

- **Abstraction:** Vehicle is designed as an abstract base class.
- **Inheritance:** Car and Van inherit from Vehicle.
- **Polymorphism:** Vehicle subclasses provide their own daily-rate calculation.
- **Interface implementation:** Rental implements IRentalOperations.
- **Encapsulation:** Entity classes maintain their internal attributes and expose operations through methods.

## 7. Running the Python Application

**Prerequisites:**

- Python 3
- Required packages, if any, listed in `requirements.txt`

From the project root, run:

Install dependencies:

```bash
python -m pip install -r requirements.txt
```

Run the domain demonstration:

```bash
python -m main.domain_demo
```

## 8. Testing and Verification

Database verification is performed using SQL Server Management Studio.

The verification activities include:

- Confirming that all six tables exist.
- Checking primary and foreign key relationships.
- Verifying sample-data row counts.
- Testing UNIQUE constraints.
- Testing CHECK constraints.
- Testing foreign key restrictions.
- Verifying DEFAULT values.
- Executing rental-related JOIN queries.

The Python `tests/` package is reserved for automated tests.

## 9. Development Sprints

### Sprint 1 – Database Layer

**Focus:**

- Repository and project structure setup.
- Entity Relationship Diagram design.
- SQL Server database creation.
- Table and constraint implementation.
- Sample-data insertion.
- Database verification.

### Sprint 2 – Domain Model

**Focus:**

- Python entity class implementation.
- Abstract Vehicle class.
- Car and Van inheritance.
- Rental operations interface.
- Domain business rules.
- Console demonstration.

## 10. Version Control

The project uses Git for source-code management and GitHub for repository hosting.

Sprint milestones are maintained using Git tags.

To view the available tags:

```bash
git tag
```

Current sprint tags:

- `sprint-1`
- `sprint-2`

## 11. Project Status

FleetFlow includes the SQL Server database implementation, database design documentation and Python domain model.

Further integration, testing and application development can be tracked through the project sprints.

---

**Project:** FleetFlow – Vehicle Rental and Logistics Management System

**Primary Database:** Microsoft SQL Server

**Programming Language:** Python