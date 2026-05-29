import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.ResultSet;
import java.sql.Statement;

public class CheckDB {
    public static void main(String[] args) {
        String url = "jdbc:postgresql://localhost:5432/ecommerce_db";
        String user = "postgres";
        String password = "postgres";
        
        try (Connection conn = DriverManager.getConnection(url, user, password)) {
            Statement stmt = conn.createStatement();
            ResultSet rs = stmt.executeQuery("SELECT email, password, role FROM users");
            while (rs.next()) {
                System.out.println("Email: " + rs.getString("email"));
                System.out.println("Password Hash: " + rs.getString("password"));
                System.out.println("Role: " + rs.getString("role"));
                System.out.println("-----------------");
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
