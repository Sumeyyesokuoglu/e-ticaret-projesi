import org.mindrot.jbcrypt.BCrypt; public class TestGen { public static void main(String[] args) { System.out.println("New Hash: " + BCrypt.hashpw("admin", BCrypt.gensalt())); } }
