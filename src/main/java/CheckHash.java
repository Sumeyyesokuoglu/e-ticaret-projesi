import org.mindrot.jbcrypt.BCrypt;
public class CheckHash {
    public static void main(String[] args) {
        String hash1 = "$2a$10$tZ2i84F.vN79fE.O5Vsh6eKvxPzQzOspM.m9r2yRsh37T6D.r6E.C";
        String hash2 = "$2a$10$KJUvqK6zK3J8SmAEXPRp3.Hds/6SCJIkBrv3AGVeCrKaALPWnSgLG";
        
        System.out.println("Hash 1 (user snippet) is 'admin'? " + BCrypt.checkpw("admin", hash1));
        System.out.println("Hash 2 (schema.sql) is 'admin'? " + BCrypt.checkpw("admin", hash2));
    }
}
