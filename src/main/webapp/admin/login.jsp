<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<c:set var="pageTitle" value="Yönetici Girişi" scope="request" />
<c:set var="activePage" value="login" scope="request" />

<jsp:include page="../header.jsp" />

<div class="form-card" style="border-color: var(--secondary);">
    <h2 style="text-align: center; margin-bottom: 2rem; color: var(--secondary);">
        <i class="fa-solid fa-user-shield"></i> Yönetici Girişi
    </h2>

    <c:if test="${errorMessage != null}">
        <div class="alert alert-danger"><i class="fa-solid fa-circle-xmark"></i> ${errorMessage}</div>
    </c:if>

    <form action="${pageContext.request.contextPath}/admin/login" method="POST">
        <input type="hidden" name="action" value="login">
        
        <div class="form-group">
            <label for="email" class="form-label">Yönetici E-Posta</label>
            <input type="email" id="email" name="email" class="form-control" placeholder="admin@domain.com" required value="${param.email}">
        </div>

        <div class="form-group">
            <label for="password" class="form-label">Şifre</label>
            <input type="password" id="password" name="password" class="form-control" placeholder="••••••" required>
        </div>

        <button type="submit" class="btn btn-primary" style="width: 100%; margin-top: 1rem; background: linear-gradient(135deg, var(--secondary), hsl(320, 80%, 40%)); border: none;">
            Sisteme Giriş Yap
        </button>
    </form>

    <div style="text-align: center; margin-top: 1.5rem; font-size: 0.9rem;">
        <a href="${pageContext.request.contextPath}/login" style="color: var(--text-muted);"><i class="fa-solid fa-user"></i> Standart Üye Girişi</a>
    </div>
</div>

<jsp:include page="../footer.jsp" />
