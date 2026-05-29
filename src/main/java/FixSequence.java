import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.Statement;

public class FixSequence {
    public static void main(String[] args) {
        String url = "jdbc:postgresql://localhost:5432/ecommerce_db";
        String user = "postgres";
        String password = "postgres";
        
        try (Connection conn = DriverManager.getConnection(url, user, password)) {
            Statement stmt = conn.createStatement();
            stmt.execute("SELECT setval('users_id_seq', (SELECT MAX(id) FROM users))");
            stmt.execute("SELECT setval('categories_id_seq', (SELECT MAX(id) FROM categories))");
            stmt.execute("SELECT setval('products_id_seq', (SELECT MAX(id) FROM products))");
            System.out.println("Sequences fixed!");
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
