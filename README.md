# Bank Management System

A Java Swing desktop app demonstrating user registration, card and PIN login, deposits, withdrawals, balance checks, fast cash, and PIN changes using MySQL.

## Requirements

- JDK 17 or newer with `java` and `javac` available in PowerShell
- MySQL Server running on the computer

The repository includes the MySQL JDBC driver. MySQL Server must be installed separately.

## Database setup

Run `database/setup-db.sql` in MySQL Workbench or from PowerShell:

```powershell
mysql -u root -p < database/setup-db.sql
```

The SQL creates the `bankSystem` database and the tables used by the application.

## Configure and run

Set the environment variables to match your MySQL account, then launch the app:

```powershell
$env:BANK_DB_URL = 'jdbc:mysql://localhost:3306/bankSystem'
$env:BANK_DB_USER = 'root'
$env:BANK_DB_PASSWORD = 'your_mysql_password'
.\run.ps1
```

The script compiles the source into `build` and opens the login window. Keep your real database password out of source control.

## Project structure

- `src/` — Java source and UI images
- `database/setup-db.sql` — schema setup
- `lib/` — MySQL Connector/J driver
- `run.ps1` — Windows build and launch script

This is a learning project. Review its SQL handling, authentication, and input validation before using real financial data.
