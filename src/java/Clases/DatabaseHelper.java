package Clases;
import java.sql.*;

public class DatabaseHelper {
   
 private Connection conn;

    public DatabaseHelper() {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            conn = DriverManager.getConnection(
                "jdbc:mysql://localhost/JuegosBD?useSSL=false&serverTimezone=UTC","root","Admin$1234"
            );
        } catch (ClassNotFoundException ex) {
            throw new RuntimeException("No se encontró el driver JDBC", ex);
        } catch (SQLException ex) {
            throw new RuntimeException("Error al conectar con la base de datos", ex);
        }
    }

    
    public Connection getConnection() {
        return conn;
    }

    
    public void close() {
        if (conn != null) {
            try {
                conn.close();
            } catch (SQLException ex) {
                System.err.println("Error al cerrar conexión: " + ex.getMessage());
            }
        }
    }   
}
