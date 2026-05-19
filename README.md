# Home Maintenance & Repair Booking System

## 📌 Project Overview
This system aims to simplify the process of booking home maintenance and repair services, connecting users with qualified technicians efficiently. The primary focus is on creating intuitive interfaces for all users, ensuring security, and providing robust functionality to manage the entire service lifecycle.

## ✨ Core Features
* **Intuitive User Experience:** Easy navigation for selecting services, viewing technicians, and confirming bookings.
* **Reliable Technician Matching:** Displaying technician ratings and availability to empower informed choices.
* **Secure & Transparent Transactions:** Ensuring safe payments and clear communication throughout the service process.

## 👥 System Users
1. **Customer:** Seeks and books services. Functionalities include booking services (plumbing, electrical, AC, painting), tracking technician location, rating completed services, and viewing service history.
2. **Technician:** Provides and manages services. Functionalities include viewing assigned tasks, updating job progress, reporting issues, and managing personal schedules.
3. **Admin:** Oversees and manages the entire platform. Functionalities include managing technician profiles, defining service categories, setting pricing, handling disputes, and generating reports.

## 🗄️ Database Architecture

### Entity Relationship Diagram (ERD)
![ERD Diagram](images/ERD.jpeg)

### Relational Schema
![Schema Diagram](images/schema-relations..png)

### Database Tables & Sample Data
Below are snapshots demonstrating the implemented database tables, relationships, and populated sample records:
* **Users, Customers & Technicians Data:** ![Tables Snapshot 1](images/table-snapshot-1.png)
* **Services, Categories & Specializations:** ![Tables Snapshot 2](images/table-snapshot-2.png)
* **Bookings, Payments & Reviews History:** ![Tables Snapshot 3](images/table-snapshot-3.png)

## 🚀 How to Run the Project
1. Clone this repository to your local machine.
2. Open SQL Server Management Studio (SSMS) or your preferred SQL client.
3. Execute the SQL scripts in the following order:
   * `SQLQuery6.sql`: Drops existing tables and creates the fresh database schema.
   * `SQLQuery7.sql`: Inserts dummy/seed data into all tables for testing.
   * `SQLQuery1.sql` & `SQLQuery8.sql`: Contains basic and complex test queries (Joins, Aggregations, Subqueries) to verify the data.

## 🛠️ System Requirements
* **Authentication & Authorization:** Secure access for all users.
* **Secure Payments:** Encrypted transactions for peace of mind.
* **Data Storage:** Efficient management of services, users, technicians, and bookings using SQL Server.
