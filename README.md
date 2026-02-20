# Employee Absence Data Warehouse

##  Project Overview

This project implements a small HR Data Warehouse using SQLite and Power BI.

The goal is to analyze employee absence patterns and calculate key KPIs such as absenteeism rate, absence trends, and distribution of sick days.

The data model follows a Star Schema design and includes multiple fact table types:
- Transactional Fact Table (TFT)
- Periodic Snapshot Fact Table (PSFT)
- Accumulating Snapshot Fact Table (ASFT)

---

##  Data Warehouse Architecture

The schema includes:

###  Dimension Tables
- dim_time – calendar information (year, month, weekday, workday flag)
- dim_employees – employee attributes (department, position, employment type)

###  Fact Tables
- TFT (Transactional Fact Table)  
  Stores daily absence events.

- PSFT (Periodic Snapshot Fact Table)  
  Stores monthly aggregated absence metrics per employee.

- ASFT (Accumulating Snapshot Fact Table)  
  Tracks absence lifecycle (From_Date → To_Date).

---

##  Implemented KPIs

- Absenteeism Rate
- Total Sick Days
- Monthly Absence Trend
- Share of One-Day Sick Leaves on Mondays
- Department-level absence analysis

---

##  Tools & Technologies

- SQLite
- SQL
- Star Schema Modeling
- Power BI
- Data Warehouse Design Concepts

---

##  Project Structure
employee-absence-data-warehouse/
│
├── sql/
│   └── schema.sql
│
├── powerbi/
│   └── AbsenceDashboard.pbix
│
├── docs/
│   └── dashboard_preview.png
│
└── README.md

---


##  Learning Objectives

This project was built as a personal practice exercise to strengthen:

- Data warehouse modeling
- Fact table design patterns
- SQL data modeling
- KPI calculation logic
- Power BI reporting

---

##  Future Improvements

- ETL pipeline implementation in Python
- Automated data loading
- Surrogate key implementation
- Advanced DAX measures
- Performance optimization

---


Sami Alabdl Razak  
