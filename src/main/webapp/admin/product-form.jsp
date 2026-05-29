<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<c:set var="isEdit" value="${product != null}" />
<c:set var="pageTitle" value="${isEdit ? 'Ürün Düzenle' : 'Yeni Ürün Ekle'}" scope="request" />
<c:set var="activePage" value="admin-orders" scope="request" />
<c:set var="activeAdminPage" value="products" scope="request" />

<jsp:include page="../header.jsp" />

<jsp:include page="admin-nav.jsp" />

<a href="${pageContext.request.contextPath}/admin/products" class="btn btn-secondary" style="margin-bottom: 2rem;">
    <i class="fa-solid fa-arrow-left"></i> Ürün Listesine Geri Dön
</a>

<div class="form-card" style="max-width: 600px; margin-top: 0;">
    <h2>${isEdit ? 'Ürün Düzenle' : 'Yeni Ürün Ekle'}</h2>
    <p style="color: var(--text-muted); margin-bottom: 1.5rem;">Lütfen ürün bilgilerini eksiksiz doldurun.</p>

    <c:if test="${errorMessage != null}">
        <div class="alert alert-danger"><i class="fa-solid fa-circle-xmark"></i> ${errorMessage}</div>
    </c:if>

    <form action="${pageContext.request.contextPath}/admin/products" method="POST" enctype="multipart/form-data" onsubmit="return validateForm()">
        <input type="hidden" name="action" value="${isEdit ? 'update' : 'create'}">
        <c:if test="${isEdit}">
            <input type="hidden" name="id" value="${product.id}">
        </c:if>

        <div class="form-group">
            <label for="name" class="form-label">Ürün Adı *</label>
            <input type="text" id="name" name="name" class="form-control" placeholder="Ürün adı" required value="${product.name}">
        </div>

        <div class="form-group">
            <label for="categoryId" class="form-label">Kategori *</label>
            <select id="categoryId" name="categoryId" class="form-control" required>
                <option value="">-- Kategori Seçin --</option>
                <c:forEach var="cat" items="${categories}">
                    <option value="${cat.id}" ${product.categoryId == cat.id ? 'selected' : ''}>${cat.name}</option>
                </c:forEach>
            </select>
        </div>

        <div class="form-group">
            <label for="price" class="form-label">Birim Fiyatı (TL) *</label>
            <input type="number" id="price" name="price" class="form-control" placeholder="0.00" step="0.01" min="0.01" required value="${product.price}">
        </div>

        <div class="form-group">
            <label for="stock" class="form-label">Stok Miktarı *</label>
            <input type="number" id="stock" name="stock" class="form-control" placeholder="0" min="0" required value="${product.stock != null ? product.stock : 0}">
        </div>

        <div class="form-group">
            <label for="imageFile" class="form-label">Ürün Görsel Yükle</label>
            <input type="file" id="imageFile" name="imageFile" class="form-control" accept="image/*">
            <input type="hidden" name="imageUrl" value="${product.imageUrl}">
            <span style="font-size: 0.8rem; color: var(--text-muted);">
                Görsel seçerseniz yüklenir, seçmezseniz mevcut görsel korunur. <c:if test="${not empty product.imageUrl}">Mevcut görsel: ${product.imageUrl}</c:if>
            </span>
        </div>

        <div class="form-group">
            <label for="description" class="form-label">Ürün Açıklaması</label>
            <textarea id="description" name="description" class="form-control" rows="4" placeholder="Ürün detay açıklaması...">${product.description}</textarea>
        </div>

        <div class="form-group" style="display: flex; align-items: center; gap: 0.5rem; margin-top: 1.5rem;">
            <input type="checkbox" id="isActive" name="isActive" value="true" ${product == null || product.active ? 'checked' : ''} style="width: 18px; height: 18px; cursor: pointer;">
            <label for="isActive" style="cursor: pointer; font-weight: 500;">Bu ürün satışa açık / aktif olsun.</label>
        </div>

        <button type="submit" class="btn btn-primary" style="width: 100%; margin-top: 2rem;">
            <i class="fa-solid fa-floppy-disk"></i> Ürünü Kaydet
        </button>
    </form>
</div>

<script>
    function validateForm() {
        var name = document.getElementById('name').value.trim();
        var price = parseFloat(document.getElementById('price').value);
        var stock = parseInt(document.getElementById('stock').value);
        var categoryId = document.getElementById('categoryId').value;

        if (name === "") {
            alert("Ürün adı boş bırakılamaz.");
            return false;
        }
        if (categoryId === "") {
            alert("Lütfen bir kategori seçin.");
            return false;
        }
        if (isNaN(price) || price <= 0) {
            alert("Fiyat 0'dan büyük olmalıdır.");
            return false;
        }
        if (isNaN(stock) || stock < 0) {
            alert("Stok miktarı negatif olamaz.");
            return false;
        }
        return true;
    }
</script>

<jsp:include page="../footer.jsp" />
