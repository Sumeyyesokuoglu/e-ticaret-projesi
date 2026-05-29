<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<c:set var="pageTitle" value="Yönetici Paneli - Ürün Yönetimi" scope="request" />
<c:set var="activePage" value="admin-orders" scope="request" />
<c:set var="activeAdminPage" value="products" scope="request" />

<jsp:include page="../header.jsp" />

<jsp:include page="admin-nav.jsp" />

<div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 2rem;">
    <div>
        <h2>Ürün Yönetimi</h2>
        <p style="color: var(--text-muted);">Sistemde kayıtlı olan tüm ürünleri listeleyebilir, düzenleyebilir veya yeni ürün ekleyebilirsiniz.</p>
    </div>
    <a href="${pageContext.request.contextPath}/admin/products?action=new" class="btn btn-success">
        <i class="fa-solid fa-plus"></i> Yeni Ürün Ekle
    </a>
</div>

<!-- Feedback Messages -->
<c:if test="${successMessage != null}">
    <div class="alert alert-success"><i class="fa-solid fa-circle-check"></i> ${successMessage}</div>
</c:if>
<c:if test="${errorMessage != null}">
    <div class="alert alert-danger"><i class="fa-solid fa-circle-xmark"></i> ${errorMessage}</div>
</c:if>

<div class="cart-table-card">
    <table>
        <thead>
            <tr>
                <th>ID</th>
                <th>Görsel</th>
                <th>Ürün Adı</th>
                <th>Kategori</th>
                <th>Fiyat</th>
                <th>Stok</th>
                <th>Durum</th>
                <th style="text-align: center;">İşlemler</th>
            </tr>
        </thead>
        <tbody>
            <c:choose>
                <c:when test="${empty products}">
                    <tr>
                        <td colspan="8" style="text-align: center; padding: 3rem; color: var(--text-muted);">
                            <i class="fa-regular fa-folder-open" style="font-size: 3rem; margin-bottom: 1rem;"></i>
                            <p>Sistemde henüz kayıtlı ürün bulunmamaktadır.</p>
                        </td>
                    </tr>
                </c:when>
                <c:otherwise>
                    <c:forEach var="prod" items="${products}">
                        <c:if test="${prod.active}">
                            <tr>
                                <td>${prod.id}</td>
                                <td>
                                    <img src="${prod.imageUrl}" alt="${prod.name}" class="table-img" onerror="this.src='https://images.unsplash.com/photo-1531403009284-440f080d1e12?w=500';">
                                </td>
                                <td style="font-weight: 600;">${prod.name}</td>
                                <td>${prod.categoryName != null ? prod.categoryName : "<em style='color:var(--text-muted)'>Kategorisiz</em>"}</td>
                                <td style="font-weight: 600; color: var(--primary-light);">
                                    <fmt:formatNumber value="${prod.price}" type="currency" currencySymbol="₺"/>
                                </td>
                                <td>
                                    <c:choose>
                                        <c:when test="${prod.stock > 0}">
                                            ${prod.stock} adet
                                        </c:when>
                                        <c:otherwise>
                                            <span style="color: var(--danger); font-weight: 600;">Tükendi</span>
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                                <td>
                                    <c:choose>
                                        <c:when test="${prod.active}">
                                            <span class="status-badge tamamlandi" style="font-size: 0.75rem; padding: 0.2rem 0.5rem;">Aktif</span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="status-badge iptal-edildi" style="font-size: 0.75rem; padding: 0.2rem 0.5rem;">Pasif</span>
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                                <td style="text-align: center; width: 180px;">
                                    <div style="display: flex; gap: 0.5rem; justify-content: center;">
                                        <a href="${pageContext.request.contextPath}/admin/products?action=edit&id=${prod.id}" class="btn btn-secondary" style="padding: 0.4rem 0.8rem; font-size: 0.85rem;" title="Düzenle">
                                            <i class="fa-solid fa-pen-to-square"></i> Düzenle
                                        </a>
                                        
                                        <form action="${pageContext.request.contextPath}/admin/products" method="POST" style="margin: 0;" onsubmit="return confirm('${prod.name} ürününü silmek istediğinize emin misiniz?');">
                                            <input type="hidden" name="action" value="delete">
                                            <input type="hidden" name="id" value="${prod.id}">
                                            <button type="submit" class="btn btn-danger" style="padding: 0.4rem 0.8rem; font-size: 0.85rem;" title="Sil">
                                                <i class="fa-solid fa-trash-can"></i> Sil
                                            </button>
                                        </form>
                                    </div>
                                </td>
                            </tr>
                        </c:if>
                    </c:forEach>
                </c:otherwise>
            </c:choose>
        </tbody>
    </table>
</div>

<jsp:include page="../footer.jsp" />
