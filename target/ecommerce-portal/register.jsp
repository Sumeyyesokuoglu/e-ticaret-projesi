<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<c:set var="pageTitle" value="Yeni Üye Kaydı" scope="request" />
<c:set var="activePage" value="register" scope="request" />

<jsp:include page="header.jsp" />

<div class="form-card">
    <h2 style="text-align: center; margin-bottom: 2rem;"><i class="fa-solid fa-user-plus"></i> Kayıt Olun</h2>

    <c:if test="${successMessage != null}">
        <div class="alert alert-success"><i class="fa-solid fa-circle-check"></i> ${successMessage}</div>
        <c:remove var="successMessage" scope="session"/>
    </c:if>
    <c:if test="${errorMessage != null}">
        <div class="alert alert-danger"><i class="fa-solid fa-circle-xmark"></i> ${errorMessage}</div>
        <c:remove var="errorMessage" scope="session"/>
    </c:if>

    <form action="${pageContext.request.contextPath}/register" method="POST" onsubmit="return validateForm()">
        <input type="hidden" name="action" value="register">

        <div class="form-group">
            <label for="fullName" class="form-label">Ad Soyad</label>
            <input type="text" id="fullName" name="fullName" class="form-control" placeholder="Adınız Soyadınız" required value="${param.fullName}">
        </div>

        <div class="form-group">
            <label for="email" class="form-label">E-Posta Adresi</label>
            <input type="email" id="email" name="email" class="form-control" placeholder="ornek@mail.com" required value="${param.email}">
        </div>

        <div class="form-group">
            <label for="password" class="form-label">Şifre (En az 6 karakter)</label>
            <input type="password" id="password" name="password" class="form-control" placeholder="••••••" required minlength="6">
        </div>

        <div class="form-group">
            <label for="phone" class="form-label">Telefon Numarası</label>
            <input type="tel" id="phone" name="phone" class="form-control" placeholder="5xx xxx xx xx" required value="${param.phone}">
        </div>

        <div class="form-group">
            <label for="address" class="form-label">Adres</label>
            <textarea id="address" name="address" class="form-control" rows="3" placeholder="Sipariş teslimat adresi..." required>${param.address}</textarea>
        </div>

        <button type="submit" class="btn btn-primary" style="width: 100%; margin-top: 1rem;">Kayıt Ol</button>
    </form>

    <div style="text-align: center; margin-top: 1.5rem; font-size: 0.9rem;">
        <span style="color: var(--text-muted);">Zaten hesabınız var mı?</span> 
        <a href="${pageContext.request.contextPath}/login">Giriş Yapın</a>
    </div>
</div>

<script>
    function validateForm() {
        var pwd = document.getElementById('password').value;
        if (pwd.length < 6) {
            alert('Şifre en az 6 karakter uzunluğunda olmalıdır.');
            return false;
        }
        return true;
    }
</script>

<jsp:include page="footer.jsp" />
