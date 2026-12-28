package bank.management.system;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.sql.Statement;

public class DatabaseConnection {
    Connection connection;
    Statement statement;

    public DatabaseConnection() {
        String url = System.getenv().getOrDefault("BANK_DB_URL", "jdbc:mysql://localhost:3306/bankSystem");
        String user = System.getenv().getOrDefault("BANK_DB_USER", "root");
        String password = System.getenv().getOrDefault("BANK_DB_PASSWORD", "");
        try {
            connection = DriverManager.getConnection(url, user, password);
            statement = connection.createStatement();
        } catch (SQLException e) {
            throw new IllegalStateException("Could not connect to the bankSystem database. Check BANK_DB_URL, BANK_DB_USER, and BANK_DB_PASSWORD.", e);
        }
    }
}

