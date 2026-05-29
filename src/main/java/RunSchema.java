import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.Statement;
import java.nio.file.Files;
import java.nio.file.Paths;

public class RunSchema {
    public static void main(String[] args) {
        String url = "jdbc:postgresql://localhost:5432/ecommerce_db";
        String user = "postgres";
        String password = "postgres";
        
        try (Connection conn = DriverManager.getConnection(url, user, password)) {
            String sql = new String(Files.readAllBytes(Paths.get("src/main/resources/schema.sql")));
            Statement stmt = conn.createStatement();
            
            // Execute the entire schema.sql
            stmt.execute(sql);
            System.out.println("Schema updated successfully!");
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
