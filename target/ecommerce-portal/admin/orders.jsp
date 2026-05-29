<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<c:set var="pageTitle" value="Yönetici Paneli - Sipariş Yönetimi" scope="request" />
<c:set var="activePage" value="admin-orders" scope="request" />
<c:set var="activeAdminPage" value="orders" scope="request" />

<jsp:include page="../header.jsp" />

<jsp:include page="admin-nav.jsp" />

<h2>Sipariş Yönetimi</h2>
<p style="color: var(--text-muted); margin-bottom: 2rem;">Sistemde kayıtlı olan tüm siparişleri görüntüleyebilir ve sipariş durumlarını güncelleyebilirsiniz.</p>

<!-- Feedback Messages -->
<c:if test="${successMessage != null}">
    <div class="alert alert-success"><i class="fa-solid fa-circle-check"></i> ${successMessage}</div>
</c:if>

<div class="cart-table-card">
    <table>
        <thead>
            <tr>
                <th>Sipariş ID</th>
                <th>Müşteri Adı</th>
                <th>Sipariş Tarihi</th>
                <th>Toplam Tutar</th>
                <th>Durum</th>
                <th style="text-align: center;">İşlem</th>
            </tr>
        </thead>
        <tbody>
            <c:choose>
                <c:when test="${empty orders}">
                    <tr>
                        <td colspan="6" style="text-align: center; padding: 3rem; color: var(--text-muted);">
                            <i class="fa-solid fa-receipt" style="font-size: 3rem; margin-bottom: 1rem;"></i>
                            <p>Sistemde henüz kayıtlı sipariş bulunmamaktadır.</p>
                        </td>
                    </tr>
                </c:when>
                <c:otherwise>
                    <c:forEach var="ord" items="${orders}">
                        <tr>
                            <td style="font-weight: 600;">#${ord.id}</td>
                            <td>${ord.customerName != null ? ord.customerName : "<em style='color:var(--text-muted)'>Silinmiş Üye</em>"}</td>
                            <td>
                                <fmt:formatDate value="${ord.orderDate}" pattern="dd.MM.yyyy HH:mm"/>
                            </td>
                            <td style="font-weight: 600; color: var(--primary-light);">
                                <fmt:formatNumber value="${ord.totalAmount}" type="currency" currencySymbol="₺"/>
                            </td>
                            <td>
                                <c:set var="statusClass" value="" />
                                <c:choose>
                                    <c:when test="${ord.status == 'Beklemede'}"><c:set var="statusClass" value="beklemede" /></c:when>
                                    <c:when test="${ord.status == 'Hazırlanıyor'}"><c:set var="statusClass" value="hazirlaniyor" /></c:when>
                                    <c:when test="${ord.status == 'Kargoya Verildi'}"><c:set var="statusClass" value="kargoya-verildi" /></c:when>
                                    <c:when test="${ord.status == 'Tamamlandı'}"><c:set var="statusClass" value="tamamlandi" /></c:when>
                                    <c:when test="${ord.status == 'İptal Edildi'}"><c:set var="statusClass" value="iptal-edildi" /></c:when>
                                </c:choose>
                                <span class="status-badge ${statusClass}">${ord.status}</span>
                            </td>
                            <td style="text-align: center; width: 140px;">
                                <a href="${pageContext.request.contextPath}/admin/orders?action=detail&id=${ord.id}" class="btn btn-secondary" style="padding: 0.4rem 0.8rem; font-size: 0.85rem;">
                                    <i class="fa-solid fa-circle-info"></i> Detay / Güncelle
                                </a>
                            </td>
                        </tr>
                    </c:forEach>
                </c:otherwise>
            </c:choose>
        </tbody>
    </table>
</div>

<jsp:include page="../footer.jsp" />
