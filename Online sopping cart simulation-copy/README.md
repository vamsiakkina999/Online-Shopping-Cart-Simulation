# Online Shopping Cart Simulation (AVVJ Cart)

A Java Swing desktop application that simulates an online shopping cart with roles for admin, supplier, and user. It includes authentication, product browsing, cart/checkout flow, and a MySQL-backed data layer.

## Features
- Role-based login (admin, supplier, user)
- Product catalog with categories and images
- Cart and order management
- Wallet balance per user
- Admin approval flow for accounts

## Tech Stack
- Java (Swing GUI)
- MySQL
- Ant/NetBeans project structure
- JDBC (MySQL Connector/J)

## Project Structure
- `src/` Java source (main entry: `user.Login`)
- `lib/` JDBC and mail dependencies
- `database.sql` DB schema + seed data
- `run.bat` Quick compile/run script (Windows)

## Prerequisites
- JDK 8+ installed and on PATH
- MySQL Server 8+ running locally

## Setup
1. **Create the database**
   - Open MySQL and run:
     ```sql
     source database.sql;
     ```
   - Or from terminal:
     ```bash
     mysql -u root -p < database.sql
     ```

2. **Configure DB credentials**
   - Update the username/password in:
     - `src/user/DBConnection.java`
   - Default in this repo:
     - URL: `jdbc:mysql://localhost:3306/avvj_cart`
     - User: `root`
     - Password: `vamsi999`

3. **Run the app**
   - Double-click `run.bat`, or run:
     ```bash
     .\run.bat
     ```
   - This compiles and launches `user.Login`.

## Default Users (from `database.sql`)
- Admin: `admin` / `admin123`
- Supplier: `supplier` / `supp123`
- User: `akira` / `akira123`

## Notes
- If you change DB password, keep `DBConnection.java` in sync.
- `UpdateDB.java` contains optional migration logic for adding size columns.

## License
This project is for educational/demo purposes.
