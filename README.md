# Bank Management System

A Java Swing desktop application that demonstrates a basic ATM and bank account workflow. The project uses Java 17 and MySQL.

## Requirements

- JDK 17 (the `java` and `javac` commands must be available in `PATH`)
- MySQL Server for database-backed actions
- MySQL Connector/J, placed in the `lib` directory to enable database access

## Run the application

On Windows, from this folder run:

```powershell
.\run.ps1
```

The script compiles the Java source into `work-classes` and opens the login window. It does not use or overwrite the checked-in IDE output directory. The login screen can open without MySQL, but signup, login, and transaction actions require a working database and Connector/J driver.

## Database configuration

The app connects to `jdbc:mysql://localhost:3306/bankSystem` as user `root` by default. Set these environment variables to match your local setup:

```powershell
$env:BANK_DB_URL = 'jdbc:mysql://localhost:3306/bankSystem'
$env:BANK_DB_USER = 'your_mysql_user'
$env:BANK_DB_PASSWORD = 'your_mysql_password'
.\run.ps1
```

Keep real credentials out of source control. The project does not include a database schema; the application expects the tables and columns referenced by the Java source files to exist in the `bankSystem` database.

## Project layout

- `src/bank/management/system/` — Java application source
- `src/icon/` — images used by the Swing screens
- `run.ps1` — compile and launch script for Windows
- `lib/` — optional local runtime dependencies (not tracked by Git)

## Notes

This is a learning/demo application. Review and harden its authentication, input validation, and database access before using it with real financial data.
