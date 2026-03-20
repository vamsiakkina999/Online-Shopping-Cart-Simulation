# Ekart Shopping Cart Simulation

A Java desktop shopping cart simulation with user, supplier, and admin dashboards, backed by a MySQL database.

## Features
- User authentication (sign up, login, forgot password)
- Role-based dashboards (user, supplier, admin)
- Product and category UI with bundled icons
- Database-backed data flow via MySQL

## Tech Stack
- Java (Swing UI)
- MySQL
- Ant/NetBeans project structure

## Prerequisites
- JDK 17+ (tested with JDK 25.0.1)
- MySQL Server

## Setup
1. Create the database and import the schema/data:
   - Use the provided `database.sql` file.
   - Example:
     ```bash
     mysql -u root -p < database.sql
     ```
   - The code expects the database name `avvj_cart` by default.

2. Update database credentials in `src/user/DBConnection.java`:
   - `URL`, `USER`, and `PASS` should match your local MySQL setup.
   - Do not commit real passwords to GitHub.

3. Ensure the MySQL JDBC driver is present in `lib/` (already included in this repo).

## Run (Windows)
```bat
run.bat
```

## Notes
- If you see a `java.nio.file.AccessDeniedException` during compilation, ensure no process is locking JARs in `lib/` and that your antivirus is not blocking access.
- This is a NetBeans/Ant-style project; you can also open it directly in NetBeans and run it from the IDE.

## License
Add a license of your choice before publishing.
