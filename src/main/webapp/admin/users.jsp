<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<c:set var="pageTitle" value="Yönetici Paneli - Müşteri Listesi" scope="request" />
<c:set var="activePage" value="admin-orders" scope="request" />
<c:set var="activeAdminPage" value="users" scope="request" />

<jsp:include page="../header.jsp" />

<jsp:include page="admin-nav.jsp" />

<h2>Müşteriler / Kayıtlı Üyeler</h2>
<p style="color: var(--text-muted); margin-bottom: 2rem;">Sistemde kayıtlı olan tüm kullanıcıların listesi aşağıdadır.</p>

<div class="cart-table-card">
    <table>
        <thead>
            <tr>
                <th>Kullanıcı ID</th>
                <th>Ad Soyad</th>
                <th>E-Posta</th>
                <th>Telefon</th>
                <th>Rol</th>
                <th>Kayıt Tarihi</th>
            </tr>
        </thead>
        <tbody>
            <c:choose>
                <c:when test="${empty users}">
                    <tr>
                        <td colspan="6" style="text-align: center; padding: 3rem; color: var(--text-muted);">
                            <i class="fa-solid fa-users-slash" style="font-size: 3rem; margin-bottom: 1rem;"></i>
                            <p>Sistemde kayıtlı kullanıcı bulunmamaktadır.</p>
                        </td>
                    </tr>
                </c:when>
                <c:otherwise>
                    <c:forEach var="usr" items="${users}">
                        <tr>
                            <td>${usr.id}</td>
                            <td style="font-weight: 600;">${usr.fullName}</td>
                            <td>${usr.email}</td>
                            <td>${usr.phone}</td>
                            <td>
                                <c:choose>
                                    <c:when test="${usr.admin}">
                                        <span class="status-badge tamamlandi" style="font-size: 0.75rem; padding: 0.2rem 0.5rem;">Yönetici</span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="status-badge beklemede" style="font-size: 0.75rem; padding: 0.2rem 0.5rem;">Müşteri</span>
                                    </c:otherwise>
                                </c:choose>
                            </td>
                            <td>
                                <fmt:formatDate value="${usr.createdAt}" pattern="dd.MM.yyyy HH:mm"/>
                            </td>
                        </tr>
                    </c:forEach>
                </c:otherwise>
            </c:choose>
        </tbody>
    </table>
</div>

<jsp:include page="../footer.jsp" />
