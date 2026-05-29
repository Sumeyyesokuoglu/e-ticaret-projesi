<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<c:set var="pageTitle" value="ElectroShop - ${product.name}" scope="request" />

<jsp:include page="header.jsp" />

<a href="${pageContext.request.contextPath}/home" class="btn btn-secondary" style="margin-bottom: 2rem;">
    <i class="fa-solid fa-arrow-left"></i> Alışverişe Geri Dön
</a>

<!-- Feedback Messages -->
<c:if test="${successMessage != null}">
    <div class="alert alert-success"><i class="fa-solid fa-circle-check"></i> ${successMessage}</div>
    <c:remove var="successMessage" scope="session"/>
</c:if>
<c:if test="${errorMessage != null}">
    <div class="alert alert-danger"><i class="fa-solid fa-circle-xmark"></i> ${errorMessage}</div>
    <c:remove var="errorMessage" scope="session"/>
</c:if>

<div class="detail-grid">
    <!-- Image -->
    <div class="detail-img-wrapper">
        <img src="${product.imageUrl}" alt="${product.name}" onerror="this.src='https://images.unsplash.com/photo-1531403009284-440f080d1e12?w=500';">
    </div>

    <!-- Info -->
    <div class="detail-info">
        <div>
            <span class="product-category" style="font-size: 0.9rem;">Kategori: ${product.categoryName}</span>
            <h1 style="margin-bottom: 0.25rem;">${product.name}</h1>
            <button type="button" onclick="toggleFavorite(${product.id}, this)" class="btn btn-secondary" style="height: 28px; display: inline-flex; align-items: center; gap: 6px; padding: 0 10px; border-radius: 14px; margin-bottom: 1.5rem; background: rgba(255,255,255,0.05); border: 1px solid var(--border-color); color: var(--text-sub);">
                <c:choose>
                    <c:when test="${not empty sessionScope.favorites and sessionScope.favorites.contains(product.id)}">
                        <i class="fa-solid fa-heart" style="color:#f87171;"></i>
                    </c:when>
                    <c:otherwise>
                        <i class="fa-regular fa-heart"></i>
                    </c:otherwise>
                </c:choose>
                <span style="font-size: 0.8rem;">Favorilere Ekle</span>
            </button>
        </div>
        
        <!-- Stock status -->
        <div class="detail-stock">
            <c:choose>
                <c:when test="${product.stock > 0}">
                    <span style="color: var(--success);"><i class="fa-solid fa-circle-check"></i> Stokta Var (Mevcut: ${product.stock} adet)</span>
                </c:when>
                <c:otherwise>
                    <span style="color: var(--danger);"><i class="fa-solid fa-circle-xmark"></i> Stokta Yok (Tükendi)</span>
                </c:otherwise>
            </c:choose>
        </div>

        <div class="detail-price">
            <fmt:formatNumber value="${product.price}" type="currency" currencySymbol="₺" maxFractionDigits="2"/>
        </div>

        <div style="border-top: 1px solid var(--border-color); padding-top: 1.5rem; margin-top: 0.5rem;">
            <h4 style="margin-bottom: 0.5rem;">Ürün Açıklaması</h4>
            <p style="color: var(--text-muted); line-height: 1.8;">${product.description}</p>
        </div>

        <!-- Add to Cart Form -->
        <div style="border-top: 1px solid var(--border-color); padding-top: 1.5rem; margin-top: 1rem;">
            <form action="${pageContext.request.contextPath}/cart" method="POST" style="display: flex; gap: 1rem; align-items: flex-end;">
                <input type="hidden" name="action" value="add">
                <input type="hidden" name="productId" value="${product.id}">
                
                <c:choose>
                    <c:when test="${product.stock > 0}">
                        <div class="form-group" style="margin-bottom: 0; width: 100px;">
                            <label class="form-label">Adet</label>
                            <input type="number" name="quantity" class="form-control" value="1" min="1" max="${product.stock}" required>
                        </div>
                        <button type="submit" class="btn btn-primary" style="flex: 1; height: 46px; white-space: nowrap;">
                            <i class="fa-solid fa-cart-plus"></i> Sepete Ekle
                        </button>
                        <a href="${pageContext.request.contextPath}/home" class="btn btn-secondary" style="height: 46px; display: flex; align-items: center; justify-content: center; padding: 0 20px; white-space: nowrap;">
                            Alışverişe Devam Et
                        </a>
                    </c:when>
                    <c:otherwise>
                        <button type="button" class="btn btn-secondary" style="flex: 1; height: 46px; white-space: nowrap;" disabled>
                            <i class="fa-solid fa-ban"></i> Stokta Yok
                        </button>
                        <a href="${pageContext.request.contextPath}/home" class="btn btn-primary" style="height: 46px; display: flex; align-items: center; justify-content: center; padding: 0 20px; white-space: nowrap;">
                            Alışverişe Devam Et
                        </a>
                    </c:otherwise>
                </c:choose>
            </form>
        </div>
    </div>
</div>

<script>
function toggleFavorite(productId, btnElement) {
    fetch('${pageContext.request.contextPath}/favorite', {
        method: 'POST',
        headers: {
            'Content-Type': 'application/x-www-form-urlencoded',
        },
        body: 'productId=' + productId
    })
    .then(response => response.json())
    .then(data => {
        if (data.status === 'unauthorized') {
            window.location.href = '${pageContext.request.contextPath}/login';
            return;
        }
        if (data.status === 'success') {
            const icon = btnElement.querySelector('i');
            if (data.isFavorite) {
                icon.className = 'fa-solid fa-heart';
                icon.style.color = '#f87171';
            } else {
                icon.className = 'fa-regular fa-heart';
                icon.style.color = 'var(--text-sub)';
            }
        } else {
            alert('Bir hata oluştu: ' + data.message);
        }
    })
    .catch(error => console.error('Error:', error));
}
</script>

<jsp:include page="footer.jsp" />
