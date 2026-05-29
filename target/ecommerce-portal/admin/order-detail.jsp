<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<c:set var="pageTitle" value="Sipariş Detayı #${order.id}" scope="request" />
<c:set var="activePage" value="admin-orders" scope="request" />
<c:set var="activeAdminPage" value="orders" scope="request" />

<jsp:include page="../header.jsp" />

<jsp:include page="admin-nav.jsp" />

<a href="${pageContext.request.contextPath}/admin/orders" class="btn btn-secondary" style="margin-bottom: 2rem;">
    <i class="fa-solid fa-arrow-left"></i> Sipariş Listesine Geri Dön
</a>

<div class="cart-grid">
    <!-- Left Side: Order Items List -->
    <div class="cart-table-card">
        <h3>Sipariş Detay Bilgisi - #${order.id}</h3>
        <p style="color: var(--text-muted); margin-bottom: 1.5rem;">Sipariş içeriğinde bulunan ürünler aşağıda listelenmiştir.</p>
        
        <table>
            <thead>
                <tr>
                    <th>Ürün Adı</th>
                    <th style="text-align: center;">Adet</th>
                    <th style="text-align: right;">Birim Fiyat</th>
                    <th style="text-align: right;">Toplam</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="item" items="${orderItems}">
                    <tr>
                        <td style="font-weight: 600;">${item.productName != null ? item.productName : "<em style='color:var(--text-muted)'>Silinmiş Ürün</em>"}</td>
                        <td style="text-align: center;">${item.quantity}</td>
                        <td style="text-align: right;"><fmt:formatNumber value="${item.unitPrice}" type="currency" currencySymbol="₺"/></td>
                        <td style="text-align: right; font-weight: 600; color: var(--primary-light);"><fmt:formatNumber value="${item.subtotal}" type="currency" currencySymbol="₺"/></td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>

        <div class="summary-row total" style="border-top: 1px solid var(--border-color); padding-top: 1.5rem; margin-top: 1rem;">
            <span>Sipariş Toplam Tutarı:</span>
            <span style="color: var(--primary-light);"><fmt:formatNumber value="${order.totalAmount}" type="currency" currencySymbol="₺"/></span>
        </div>
    </div>

    <!-- Right Side: Order Info & Status Update -->
    <div class="cart-summary-card">
        <h3>Sipariş Durumu & Müşteri</h3>
        <div style="border-top: 1px solid var(--border-color); margin-top: 1rem; padding-top: 1rem; font-size: 0.95rem; display: flex; flex-direction: column; gap: 0.8rem;">
            <div><strong>Müşteri Adı:</strong> ${order.customerName != null ? order.customerName : "Silinmiş Üye"}</div>
            <div><strong>Sipariş Tarihi:</strong> <fmt:formatDate value="${order.orderDate}" pattern="dd MMMM yyyy, HH:mm"/></div>
            <div>
                <strong>Mevcut Durum:</strong> 
                <c:set var="statusClass" value="" />
                <c:choose>
                    <c:when test="${order.status == 'Beklemede'}"><c:set var="statusClass" value="beklemede" /></c:when>
                    <c:when test="${order.status == 'Hazırlanıyor'}"><c:set var="statusClass" value="hazirlaniyor" /></c:when>
                    <c:when test="${order.status == 'Kargoya Verildi'}"><c:set var="statusClass" value="kargoya-verildi" /></c:when>
                    <c:when test="${order.status == 'Tamamlandı'}"><c:set var="statusClass" value="tamamlandi" /></c:when>
                    <c:when test="${order.status == 'İptal Edildi'}"><c:set var="statusClass" value="iptal-edildi" /></c:when>
                </c:choose>
                <span class="status-badge ${statusClass}">${order.status}</span>
            </div>
        </div>

        <div style="border-top: 1px solid var(--border-color); margin-top: 1.5rem; padding-top: 1.5rem;">
            <form action="${pageContext.request.contextPath}/admin/orders" method="POST">
                <input type="hidden" name="action" value="updateStatus">
                <input type="hidden" name="id" value="${order.id}">
                
                <div class="form-group">
                    <label for="status" class="form-label">Sipariş Durumunu Güncelle</label>
                    <select id="status" name="status" class="form-control" required>
                        <option value="Beklemede" ${order.status == 'Beklemede' ? 'selected' : ''}>Beklemede</option>
                        <option value="Hazırlanıyor" ${order.status == 'Hazırlanıyor' ? 'selected' : ''}>Hazırlanıyor</option>
                        <option value="Kargoya Verildi" ${order.status == 'Kargoya Verildi' ? 'selected' : ''}>Kargoya Verildi</option>
                        <option value="Tamamlandı" ${order.status == 'Tamamlandı' ? 'selected' : ''}>Tamamlandı</option>
                        <option value="İptal Edildi" ${order.status == 'İptal Edildi' ? 'selected' : ''}>İptal Edildi</option>
                    </select>
                </div>

                <button type="submit" class="btn btn-primary" style="width: 100%; margin-top: 1rem;">
                    <i class="fa-solid fa-pen-fancy"></i> Durumu Güncelle
                </button>
            </form>
        </div>
    </div>
</div>

<jsp:include page="../footer.jsp" />
