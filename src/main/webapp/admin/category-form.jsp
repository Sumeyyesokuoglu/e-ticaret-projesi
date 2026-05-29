<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<c:set var="isEdit" value="${category != null}" />
<c:set var="pageTitle" value="${isEdit ? 'Kategori Düzenle' : 'Yeni Kategori Ekle'}" scope="request" />
<c:set var="activePage" value="admin-orders" scope="request" />
<c:set var="activeAdminPage" value="categories" scope="request" />

<jsp:include page="../header.jsp" />

<jsp:include page="admin-nav.jsp" />

<a href="${pageContext.request.contextPath}/admin/categories" class="btn btn-secondary" style="margin-bottom: 2rem;">
    <i class="fa-solid fa-arrow-left"></i> Kategori Listesine Geri Dön
</a>

<div class="form-card" style="max-width: 600px; margin-top: 0;">
    <h2>${isEdit ? 'Kategori Düzenle' : 'Yeni Kategori Ekle'}</h2>
    <p style="color: var(--text-muted); margin-bottom: 1.5rem;">Lütfen kategori bilgilerini eksiksiz doldurun.</p>

    <c:if test="${errorMessage != null}">
        <div class="alert alert-danger"><i class="fa-solid fa-circle-xmark"></i> ${errorMessage}</div>
    </c:if>

    <form action="${pageContext.request.contextPath}/admin/categories" method="POST" onsubmit="return validateForm()">
        <input type="hidden" name="action" value="${isEdit ? 'update' : 'create'}">
        <c:if test="${isEdit}">
            <input type="hidden" name="id" value="${category.id}">
        </c:if>

        <div class="form-group">
            <label for="name" class="form-label">Kategori Adı *</label>
            <input type="text" id="name" name="name" class="form-control" placeholder="Kategori adı" required value="${category.name}">
        </div>

        <div class="form-group">
            <label for="description" class="form-label">Kategori Açıklaması</label>
            <textarea id="description" name="description" class="form-control" rows="4" placeholder="Kategori detay açıklaması...">${category.description}</textarea>
        </div>

        <div class="form-group" style="display: flex; align-items: center; gap: 0.5rem; margin-top: 1.5rem;">
            <input type="checkbox" id="isActive" name="isActive" value="true" ${category == null || category.active ? 'checked' : ''} style="width: 18px; height: 18px; cursor: pointer;">
            <label for="isActive" style="cursor: pointer; font-weight: 500;">Bu kategori aktif olsun (Ürünler bu kategori altında listelenebilir).</label>
        </div>

        <button type="submit" class="btn btn-primary" style="width: 100%; margin-top: 2rem;">
            <i class="fa-solid fa-floppy-disk"></i> Kategoriyi Kaydet
        </button>
    </form>
</div>

<script>
    function validateForm() {
        var name = document.getElementById('name').value.trim();
        if (name === "") {
            alert("Kategori adı boş bırakılamaz.");
            return false;
        }
        return true;
    }
</script>

<jsp:include page="../footer.jsp" />
