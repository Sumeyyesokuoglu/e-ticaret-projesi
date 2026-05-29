<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<c:set var="pageTitle" value="Yönetici Paneli - Kategori Yönetimi" scope="request" />
<c:set var="activePage" value="admin-orders" scope="request" />
<c:set var="activeAdminPage" value="categories" scope="request" />

<jsp:include page="../header.jsp" />

<jsp:include page="admin-nav.jsp" />

<div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 2rem;">
    <div>
        <h2>Kategori Yönetimi</h2>
        <p style="color: var(--text-muted);">Sistemde tanımlı olan ürün kategorilerini listeleyebilir, düzenleyebilir veya yeni kategori ekleyebilirsiniz.</p>
    </div>
    <a href="${pageContext.request.contextPath}/admin/categories?action=new" class="btn btn-success">
        <i class="fa-solid fa-plus"></i> Yeni Kategori Ekle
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
                <th>Kategori Adı</th>
                <th>Açıklama</th>
                <th>Durum</th>
                <th style="text-align: center;">İşlemler</th>
            </tr>
        </thead>
        <tbody>
            <c:choose>
                <c:when test="${empty categories}">
                    <tr>
                        <td colspan="5" style="text-align: center; padding: 3rem; color: var(--text-muted);">
                            <i class="fa-regular fa-folder-open" style="font-size: 3rem; margin-bottom: 1rem;"></i>
                            <p>Sistemde henüz kayıtlı kategori bulunmamaktadır.</p>
                        </td>
                    </tr>
                </c:when>
                <c:otherwise>
                    <c:forEach var="cat" items="${categories}">
                        <c:if test="${cat.active}">
                            <tr>
                                <td>${cat.id}</td>
                                <td style="font-weight: 600;">${cat.name}</td>
                                <td style="color: var(--text-muted); max-width: 300px; overflow: hidden; text-overflow: ellipsis; white-space: nowrap;">
                                    ${cat.description}
                                </td>
                                <td>
                                    <c:choose>
                                        <c:when test="${cat.active}">
                                            <span class="status-badge tamamlandi" style="font-size: 0.75rem; padding: 0.2rem 0.5rem;">Aktif</span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="status-badge iptal-edildi" style="font-size: 0.75rem; padding: 0.2rem 0.5rem;">Pasif</span>
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                                <td style="text-align: center; width: 220px;">
                                    <div style="display: flex; gap: 0.5rem; justify-content: center;">
                                        <a href="${pageContext.request.contextPath}/admin/categories?action=edit&id=${cat.id}" class="btn btn-secondary" style="padding: 0.4rem 0.8rem; font-size: 0.85rem;" title="Düzenle">
                                            <i class="fa-solid fa-pen-to-square"></i> Düzenle
                                        </a>
                                        
                                        <form action="${pageContext.request.contextPath}/admin/categories" method="POST" style="margin: 0;" onsubmit="return confirm('${cat.name} kategorisini silmek istediğinize emin misiniz? (Eğer kategoriye bağlı ürün varsa pasif duruma getirilecektir)');">
                                            <input type="hidden" name="action" value="delete">
                                            <input type="hidden" name="id" value="${cat.id}">
                                            <button type="submit" class="btn btn-danger" style="padding: 0.4rem 0.8rem; font-size: 0.85rem;" title="Sil">
                                                <i class="fa-solid fa-trash-can"></i> Sil / Pasif Yap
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
