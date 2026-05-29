<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<c:set var="pageTitle" value="Alışveriş Sepetim" scope="request" />
<c:set var="activePage" value="cart" scope="request" />

<jsp:include page="header.jsp" />

<h1 style="margin-bottom: 2rem;"><i class="fa-solid fa-shopping-cart"></i> Alışveriş Sepetiniz</h1>

<c:if test="${successMessage != null}">
    <div class="alert alert-success"><i class="fa-solid fa-circle-check"></i> ${successMessage}</div>
    <c:remove var="successMessage" scope="session"/>
</c:if>
<c:if test="${errorMessage != null}">
    <div class="alert alert-danger"><i class="fa-solid fa-circle-xmark"></i> ${errorMessage}</div>
    <c:remove var="errorMessage" scope="session"/>
</c:if>

<c:choose>
    <c:when test="${empty sessionScope.cart || empty sessionScope.cart.items}">
        <div class="form-card" style="text-align: center; max-width: 600px; padding: 4rem 2rem;">
            <i class="fa-solid fa-cart-shopping" style="font-size: 4rem; color: var(--text-muted); margin-bottom: 1.5rem;"></i>
            <h3>Sepetiniz boş!</h3>
            <p style="color: var(--text-muted); margin-bottom: 2rem; margin-top: 0.5rem;">Sepetinizde henüz ürün bulunmuyor. Hemen alışverişe başlayın!</p>
            <a href="${pageContext.request.contextPath}/home" class="btn btn-primary">
                <i class="fa-solid fa-store"></i> Alışverişe Başla
            </a>
        </div>
    </c:when>
    <c:otherwise>
        <div class="cart-grid">
            <!-- Left Side: Table of items -->
            <div class="cart-table-card">
                <table>
                    <thead>
                        <tr>
                            <th colspan="2">Ürün Bilgisi</th>
                            <th>Fiyat</th>
                            <th>Adet</th>
                            <th>Toplam</th>
                            <th>İşlem</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="item" items="${sessionScope.cart.items}">
                            <tr>
                                <td style="width: 70px;">
                                    <img src="${item.product.imageUrl}" alt="${item.product.name}" class="table-img" onerror="this.src='https://images.unsplash.com/photo-1531403009284-440f080d1e12?w=500';">
                                </td>
                                <td>
                                    <h4 style="margin: 0; font-size: 1rem;">${item.product.name}</h4>
                                    <span style="font-size: 0.8rem; color: var(--text-muted);">Stok: ${item.product.stock} adet</span>
                                </td>
                                <td>
                                    <fmt:formatNumber value="${item.product.price}" type="currency" currencySymbol="₺"/>
                                </td>
                                <td style="width: 120px;">
                                    <form action="${pageContext.request.contextPath}/cart" method="POST" style="margin: 0; display: flex; gap: 0.25rem;">
                                        <input type="hidden" name="action" value="update">
                                        <input type="hidden" name="productId" value="${item.product.id}">
                                        <input type="number" name="quantity" class="form-control" value="${item.quantity}" min="1" max="${item.product.stock}" style="padding: 0.4rem; text-align: center;" onchange="this.form.submit()">
                                    </form>
                                </td>
                                <td style="font-weight: 600;">
                                    <fmt:formatNumber value="${item.subtotal}" type="currency" currencySymbol="₺"/>
                                </td>
                                <td>
                                    <form action="${pageContext.request.contextPath}/cart" method="POST" style="margin: 0;">
                                        <input type="hidden" name="action" value="remove">
                                        <input type="hidden" name="productId" value="${item.product.id}">
                                        <button type="submit" class="btn btn-danger" style="padding: 0.4rem 0.8rem; font-size: 0.85rem;" title="Sepetten Çıkar">
                                            <i class="fa-solid fa-trash-can"></i>
                                        </button>
                                    </form>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>

                <div style="display: flex; justify-content: space-between; align-items: center;">
                    <a href="${pageContext.request.contextPath}/home" class="btn btn-secondary">
                        <i class="fa-solid fa-arrow-left"></i> Alışverişe Devam Et
                    </a>
                    
                    <form action="${pageContext.request.contextPath}/cart" method="POST" style="margin: 0;">
                        <input type="hidden" name="action" value="clear">
                        <button type="submit" class="btn btn-danger">
                            <i class="fa-solid fa-trash-arrow-up"></i> Sepeti Temizle
                        </button>
                    </form>
                </div>
            </div>

            <!-- Right Side: Checkout Summary -->
            <div class="cart-summary-card">
                <h3 style="border-bottom: 2px solid var(--border-color); padding-bottom: 0.8rem; margin-bottom: 1.5rem;">Sipariş Özeti</h3>
                
                <div class="summary-row">
                    <span>Toplam Ürün:</span>
                    <span>${sessionScope.cart.itemCount} adet</span>
                </div>
                
                <div class="summary-row total">
                    <span>Genel Toplam:</span>
                    <span>
                        <fmt:formatNumber value="${sessionScope.cart.totalPrice}" type="currency" currencySymbol="₺"/>
                    </span>
                </div>

                <form action="${pageContext.request.contextPath}/orders" method="POST" style="margin-top: 2rem;">
                    <input type="hidden" name="action" value="checkout">
                    <button type="submit" class="btn btn-success" style="width: 100%; padding: 1rem;">
                        <i class="fa-solid fa-credit-card"></i> Siparişi Tamamla
                    </button>
                </form>
                
                <c:if test="${sessionScope.user == null}">
                    <p style="color: var(--text-muted); font-size: 0.8rem; text-align: center; margin-top: 1rem;">
                        * Siparişi tamamlamak için giriş yapmanız gerekmektedir.
                    </p>
                </c:if>
            </div>
        </div>
    </c:otherwise>
</c:choose>

<jsp:include page="footer.jsp" />
