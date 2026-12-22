# Bank Management System

A Java Swing desktop application demonstrating account signup, login, and ATM banking workflows backed by MySQL.

## Included

- `src/` — Java source and application images
- `database/setup-db.sql` — creates the database and application tables
- `lib/mysql-connector-j-8.4.0.jar` — MySQL JDBC driver
- `run.ps1` — compiles and launches the login screen
- `setup-and-run.ps1` — checks the local MySQL server, installs the schema, and launches the app

## Requirements

- JDK 17 with `java` and `javac` on `PATH`
- MySQL Server 8.0 or newer installed and running on the computer

The ZIP includes the JDBC driver and schema. MySQL Server itself must be installed separately.

## Start the complete app

1. Start the MySQL Server service. On Windows, open **Services**, find the MySQL service (often named `MySQL80`), and start it.
2. Open PowerShell in this project folder and run:

   ```powershell
   .\setup-and-run.ps1
   ```

3. Enter the MySQL username (press Enter to use `root`) and its password when asked. The script creates the `bankSystem` database and tables, then compiles and opens the app.

The setup script does not store the entered password in the project files. It is used only for the setup and app processes in that PowerShell session.

To compile and open only the login screen without initializing the database, use `.\run.ps1`. Database actions still need a configured MySQL server.

## Database settings

The setup script defaults to `127.0.0.1:3306`. Override the connection details before running it if needed:

```powershell
$env:BANK_DB_HOST = '127.0.0.1'
$env:BANK_DB_PORT = '3306'
$env:BANK_DB_USER = 'root'
.\setup-and-run.ps1
```

## Notes

This is a learning/demo app. It uses simple SQL statements and should not be used with real financial data without a security review. MySQL Connector/J 8.4.0 is distributed under the GNU GPL version 2 with the Universal FOSS Exception; see the [official artifact details](https://central.sonatype.com/artifact/com.mysql/mysql-connector-j/8.4.0).
