# 🎓 University Course Management System (SQL Project)

## 📌 Project Overview

The **University Course Management System** is a structured SQL-based database project designed to manage and organize university data efficiently.

It includes multiple interconnected tables such as students, courses, instructors, enrollments, and departments to simulate a real-world academic system.

---

## 🎯 Objective

The goal of this project is to:

* Apply core and advanced **SQL concepts**
* Design a **relational database system**
* Perform **CRUD operations**
* Execute **complex queries** including joins, subqueries, aggregations, and window functions

---

## 🗂️ Database Structure

### 📘 Tables Included:

* **Students** – Stores student information
* **Courses** – Contains course details
* **Instructors** – Holds instructor data
* **Enrollments** – Maps students to courses
* **Departments** – Stores department info

---

## 🛠️ Technologies Used

* SQL (MySQL)
* Relational Database Concepts

---

## 📊 Key Features

### ✅ CRUD Operations

* Insert, Update, Delete, and Retrieve records from all tables

### 🔗 Joins

* INNER JOIN
* LEFT JOIN

### 📈 Aggregations

* COUNT
* AVG
* MAX

### 🔍 Advanced Queries

* Subqueries
* GROUP BY & HAVING
* Window Functions

### 🧠 Logic-Based Queries

* CASE statements
* Date functions
* String concatenation

---

## 📌 Sample Queries Included

* Retrieve students enrolled after 2022
* Find courses offered by Mathematics department
* Count students per course
* Identify students enrolled in multiple courses
* Calculate average course credits
* Find highest instructor salary
* Label students as **Senior / Junior**
* Running total of enrollments

---

## 🧾 Database Schema (Conceptual)

```
Students ─────┐
              │
              ▼
         Enrollments ◄──── Courses ◄──── Departments
              ▲
              │
        Instructors
```

---

## ▶️ How to Run the Project

1. Open MySQL / SQL Workbench
2. Create a new database:

   ```sql
   CREATE DATABASE UniversityDB;
   USE UniversityDB;
   ```
3. Run the provided SQL script
4. Execute queries to test functionality

---

## 📸 Project Preview

*(Add your screenshot here)*

```
📂 Example:
![Dashboard](dashboard.png)
```

---

## 🚀 Learning Outcomes

By completing this project, you will:

* Understand **database normalization**
* Gain hands-on experience with **SQL queries**
* Learn **real-world data relationships**
* Improve problem-solving using SQL

---

## 📁 Project Structure

```
📦 University-Course-Management-System
 ┣ 📜 project.sql
 ┣ 📸 dashboard.png
 ┗ 📄 README.md
```

---

## 🙌 Conclusion

This project is a complete demonstration of SQL capabilities in building a functional database system. It is ideal for **students, beginners, and portfolio building**.

---

## ⭐ Support

If you like this project, consider giving it a ⭐ on GitHub!

---
