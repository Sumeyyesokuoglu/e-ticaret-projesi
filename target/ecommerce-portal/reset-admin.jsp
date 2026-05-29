<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.ecommerce.dao.DBConnection" %>
<%@ page import="org.mindrot.jbcrypt.BCrypt" %>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Admin Şifre Sıfırlama</title>
    <style>
        body { background: #0d0d0f; color: #f0eff5; font-family: sans-serif; display: flex; align-items: center; justify-content: center; height: 100vh; margin: 0; }
        .box { background: #141418; border: 1px solid #333; border-radius: 14px; padding: 40px; text-align: center; max-width: 400px; }
        .success { color: #4ade80; font-size: 18px; margin: 20px 0; }
        .error { color: #f87171; font-size: 16px; margin: 20px 0; }
        .info { color: #a78bfa; font-size: 14px; margin: 10px 0; }
        a { color: #8b5cf6; text-decoration: none; display: inline-block; margin-top: 20px; padding: 10px 24px; border: 1px solid #8b5cf6; border-radius: 8px; }
    </style>
</head>
<body>
<div class="box">
    <h2>🔐 Admin Şifre Sıfırlama</h2>
<%
    String newPassword = "admin123";
    String newHash = BCrypt.hashpw(newPassword, BCrypt.gensalt());
    String sql = "UPDATE users SET password = ? WHERE email = 'admin@ecommerce.com' AND role = 'admin'";
    try (Connection conn = DBConnection.getConnection();
         PreparedStatement ps = conn.prepareStatement(sql)) {
        ps.setString(1, newHash);
        int rows = ps.executeUpdate();
        if (rows > 0) {
%>
    <div class="success">✅ Şifre başarıyla güncellendi!</div>
    <div class="info"><b>E-posta:</b> admin@ecommerce.com</div>
    <div class="info"><b>Şifre:</b> admin123</div>
    <p style="color:#6b6a72; font-size:13px; margin-top:20px;">⚠️ Giriş yaptıktan sonra bu sayfayı silin!</p>
    <a href="${pageContext.request.contextPath}/admin/login">Admin Girişine Git →</a>
<%
        } else {
%>
    <div class="error">❌ Kullanıcı bulunamadı! Veritabanında admin@ecommerce.com ile role='admin' olan bir kayıt yok.</div>
    <div class="info">Önce SQL script'inizin doğru çalıştığından emin olun.</div>
<%
        }
    } catch (Exception e) {
%>
    <div class="error">❌ Veritabanı hatası: <%= e.getMessage() %></div>
<%
    }
%>
</div>
</body>
</html>
