# Vehicle Booking System

This project represents a **Vehicle Booking System** database design using PostgreSQL.  
It focuses on relational database concepts such as users, vehicles, and bookings.

---

## 📦 Database Tables

### users
Stores information about system users such as customers and admins.

**Columns:**
- user_id
- name
- email
- phone_number
- role

---

### vehicles
Stores details of vehicles available for booking.

**Columns:**
- vehicle_id
- name
- type (car, bike, truck)
- model
- registration_number
- rental_price
- status (available, rented, maintenance)

---

### booking
Stores vehicle booking records.

**Columns:**
- booking_id
- user_id
- vehicle_id
- start_date
- end_date
- status
- total_cost

---

## 🎯 Project Features
- User management with roles (admin, customer)
- Vehicle management with availability status
- Vehicle booking system with date range
- Relationship between users, vehicles, and bookings

---

## 🧠 Database Concepts Used
- Primary Key & Foreign Key
- One-to-Many relationships
- Enum types
- Data integrity with constraints

---

## 🛠️ Technology
- Database: PostgreSQL
- SQL Features: ENUM, JOIN, GROUP BY, HAVING, NOT EXISTS

---

## 📌 Notes
- Enum values are case-sensitive in PostgreSQL
- Foreign keys ensure relational integrity
- This schema is suitable for learning and small projects

---