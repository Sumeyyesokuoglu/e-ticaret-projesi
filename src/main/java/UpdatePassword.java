import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

public class UpdatePassword {
    public static void main(String[] args) {
        String url = "jdbc:postgresql://localhost:5432/ecommerce_db";
        String user = "postgres";
        String password = "postgres";
        
        try (Connection conn = DriverManager.getConnection(url, user, password)) {
            String sql = "UPDATE users SET password = ? WHERE email = ?";
            try (PreparedStatement pstmt = conn.prepareStatement(sql)) {
                pstmt.setString(1, "$2a$10$y68u84pgzDx1Ma7ug1wCZuqh8wAOHCEqBjyzq/nS5//X4F.f9J.qS");
                pstmt.setString(2, "admin@ecommerce.com");
                int affectedRows = pstmt.executeUpdate();
                System.out.println("Updated rows: " + affectedRows);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
