<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<c:set var="pageTitle" value="Üye Girişi" scope="request" />
<c:set var="activePage" value="login" scope="request" />

<jsp:include page="header.jsp" />

<div class="form-card">
    <h2 style="text-align: center; margin-bottom: 2rem;"><i class="fa-solid fa-right-to-bracket"></i> Üye Girişi</h2>

    <c:if test="${successMessage != null}">
        <div class="alert alert-success"><i class="fa-solid fa-circle-check"></i> ${successMessage}</div>
        <c:remove var="successMessage" scope="session"/>
    </c:if>
    <c:if test="${errorMessage != null}">
        <div class="alert alert-danger"><i class="fa-solid fa-circle-xmark"></i> ${errorMessage}</div>
        <c:remove var="errorMessage" scope="session"/>
    </c:if>

    <form action="${pageContext.request.contextPath}/login" method="POST">
        <input type="hidden" name="action" value="login">
        
        <div class="form-group">
            <label for="email" class="form-label">E-Posta Adresi</label>
            <input type="email" id="email" name="email" class="form-control" placeholder="ornek@mail.com" required value="${param.email}">
        </div>

        <div class="form-group">
            <label for="password" class="form-label">Şifre</label>
            <input type="password" id="password" name="password" class="form-control" placeholder="••••••" required>
        </div>

        <button type="submit" class="btn btn-primary" style="width: 100%; margin-top: 1rem;">Giriş Yap</button>
    </form>

    <div style="text-align: center; margin-top: 1.5rem; font-size: 0.9rem;">
        <span style="color: var(--text-muted);">Hesabınız yok mu?</span> 
        <a href="${pageContext.request.contextPath}/register">Kayıt Olun</a>
    </div>
    
    <div style="text-align: center; margin-top: 1rem; padding-top: 1rem; border-top: 1px solid var(--border-color); font-size: 0.85rem;">
        <a href="${pageContext.request.contextPath}/admin/login" style="color: var(--text-muted);"><i class="fa-solid fa-user-shield"></i> Yönetici Girişi</a>
    </div>
</div>

<jsp:include page="footer.jsp" />
