# Bank Management System

A Java Swing desktop application demonstrating account signup, login, and ATM banking workflows backed by MySQL.

## Included files

- `src/` — Java source and application images
- `database/setup-db.sql` — creates the database and tables used by the application
- `lib/mysql-connector-j-8.4.0.jar` — MySQL JDBC driver
- `run.ps1` — compiles and launches the application on Windows

## Requirements

- JDK 17 with `java` and `javac` on `PATH`
- MySQL Server installed and running locally (or another reachable MySQL server)

The ZIP includes the Java driver and database schema, but MySQL Server itself must be installed separately.

## Set up MySQL

1. Install and start MySQL Server.
2. Run the included `database/setup-db.sql` script using MySQL Workbench or the MySQL command line. For example:

   ```powershell
   mysql -u root -p < database/setup-db.sql
   ```

3. Set your connection settings in PowerShell. Use your own MySQL credentials:

   ```powershell
   $env:BANK_DB_URL = 'jdbc:mysql://localhost:3306/bankSystem'
   $env:BANK_DB_USER = 'root'
   $env:BANK_DB_PASSWORD = 'your_mysql_password'
   ```

## Run

From the project folder:

```powershell
.\run.ps1
```

The script compiles sources into `work-classes` and launches the login screen. It automatically adds JAR files from `lib` to the runtime classpath.

## Security and licensing

This is a learning/demo application. It uses simple SQL statements and should not be used with real financial data without a security review. Never commit real database passwords.

MySQL Connector/J 8.4.0 is distributed under the GNU General Public License version 2 with the Universal FOSS Exception. See the [official Connector/J artifact details](https://central.sonatype.com/artifact/com.mysql/mysql-connector-j/8.4.0) for license information.
