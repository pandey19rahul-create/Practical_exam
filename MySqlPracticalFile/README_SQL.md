# 🎓 SPAT — Student Performance & Attendance Tracker

[![Database](https://img.shields.io/badge/Database-MySQL-00758F?style=for-the-badge&logo=mysql&logoColor=white)](https://www.mysql.com/)
[![Scale](https://img.shields.io/badge/Scale-5000+%20Students-4CAF50?style=for-the-badge&logo=databricks&logoColor=white)](#)
[![Queries](https://img.shields.io/badge/Queries-27+%20Analytics-9C27B0?style=for-the-badge&logo=graphql&logoColor=white)](#)
[![Status](https://img.shields.io/badge/Build-Passing-2ECC71?style=for-the-badge&logo=github-actions&logoColor=white)](#)
[![License](https://img.shields.io/badge/License-MIT-blue.svg?style=for-the-badge)](https://opensource.org/licenses/MIT)

> **SPAT** is a high-performance relational database ecosystem designed for modern educational institutions. It tracks student progress, courses, faculty assignments, daily attendance patterns, and comprehensive grading metrics across 10 academic departments.

---

## 📌 Table of Contents

- [🌌 Architecture & Schema Design](#-architecture--schema-design)
- [🚀 Quick Setup & Installation](#-quick-setup--installation)
- [📦 Database Schema (DDL)](#-database-schema-ddl)
- [📥 CRUD Operations](#-crud-operations)
- [📊 Analytics & Query Suite](#-analytics--query-suite)
  - [1. Academic Department Analysis](#1-academic-department-analysis)
  - [2. Performance & Grade Analytics](#2-performance--grade-analytics)
  - [3. Attendance Monitoring & Risk Tracking](#3-attendance-monitoring--risk-tracking)
  - [4. Advanced Window Functions & Running Totals](#4-advanced-window-functions--running-totals)
  - [5. Utilities, Transformations & Data Quality](#5-utilities-transformations--data-quality)
- [✨ Features at a Glance](#-features-at-a-glance)

---

## 🌌 Architecture & Schema Design

The relational model utilizes strongly enforced Foreign Key constraints to maintain referential integrity across 7 core entities:

```mermaid
erDiagram
    DEPARTMENTS ||--o{ STUDENTS : "enrolls"
    DEPARTMENTS ||--o{ FACULTY : "employs"
    FACULTY ||--o{ COURSES : "teaches"
    STUDENTS ||--o{ ENROLLMENTS : "registers"
    COURSES ||--o{ ENROLLMENTS : "includes"
    STUDENTS ||--o{ ATTENDANCE : "logs"
    COURSES ||--o{ ATTENDANCE : "conducts"
    STUDENTS ||--o{ GRADES : "earns"
    COURSES ||--o{ GRADES : "records"

    DEPARTMENTS {
        int department_id PK
        string department_name
    }
    STUDENTS {
        int student_id PK
        string name
        date dob
        string gender
        string email
        string phone_number
        string address
        date admission_date
        int department_id FK
    }
    FACULTY {
        int faculty_id PK
        string name
        string email
        string phone_number
        int department_id FK
    }
    COURSES {
        int course_id PK
        string course_name
        int faculty_id FK
    }
    ENROLLMENTS {
        int enrollment_id PK
        int student_id FK
        int course_id FK
        date enrollment_date
    }
    ATTENDANCE {
        int attendance_id PK
        int student_id FK
        int course_id FK
        date attendance_date
        string status
    }
    GRADES {
        int grade_id PK
        int student_id FK
        int course_id FK
        int marks_obtained
        string grade
    }