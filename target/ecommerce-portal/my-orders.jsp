<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<c:set var="pageTitle" value="Siparişlerim" scope="request" />
<c:set var="activePage" value="my-orders" scope="request" />

<jsp:include page="header.jsp" />

<h1 style="margin-bottom: 2rem;"><i class="fa-solid fa-box-open"></i> Sipariş Geçmişiniz</h1>

<c:if test="${successMessage != null}">
    <div class="alert alert-success"><i class="fa-solid fa-circle-check"></i> ${successMessage}</div>
</c:if>

<c:set var="gridCols" value="1fr" />
<c:if test="${selectedOrder != null}"><c:set var="gridCols" value="1fr 1fr" /></c:if>
<div style="display: grid; grid-template-columns: ${gridCols}; gap: 2rem; align-items: start;">
    
    <!-- Orders Table -->
    <div class="cart-table-card">
        <h3>Tüm Siparişleriniz</h3>
        <c:choose>
            <c:when test="${empty orders}">
                <div style="text-align: center; padding: 3rem; color: var(--text-muted);">
                    <i class="fa-solid fa-receipt" style="font-size: 3rem; margin-bottom: 1rem;"></i>
                    <p>Henüz verilmiş bir siparişiniz bulunmamaktadır.</p>
                </div>
            </c:when>
            <c:otherwise>
                <table style="margin-top: 1rem;">
                    <thead>
                        <tr>
                            <th>No</th>
                            <th>Tarih</th>
                            <th>Tutar</th>
                            <th>Durum</th>
                            <th>Detay</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="ord" items="${orders}">
                            <tr style="${selectedOrder.id == ord.id ? 'background-color: rgba(255, 255, 255, 0.05);' : ''}">
                                <td style="font-weight: 600;">#${ord.id}</td>
                                <td>
                                    <fmt:formatDate value="${ord.orderDate}" pattern="dd.MM.yyyy HH:mm"/>
                                </td>
                                <td style="font-weight: 600; color: var(--primary-light);">
                                    <fmt:formatNumber value="${ord.totalAmount}" type="currency" currencySymbol="₺"/>
                                </td>
                                <td>
                                    <!-- Dynamic class matching status -->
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
                                <td>
                                    <a href="${pageContext.request.contextPath}/orders?action=detail&id=${ord.id}" class="btn btn-secondary" style="padding: 0.4rem 0.8rem; font-size: 0.85rem;">
                                        <i class="fa-solid fa-circle-info"></i> Detay
                                    </a>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </c:otherwise>
        </c:choose>
    </div>

    <!-- Order Items Detail Panel -->
    <c:if test="${selectedOrder != null}">
        <div class="cart-summary-card">
            <div style="display: flex; justify-content: space-between; align-items: center; border-bottom: 2px solid var(--border-color); padding-bottom: 0.8rem; margin-bottom: 1.5rem;">
                <h3 style="margin-bottom: 0;">Sipariş Detayı #${selectedOrder.id}</h3>
                <a href="${pageContext.request.contextPath}/orders" style="color: var(--text-muted); font-size: 1.2rem;"><i class="fa-solid fa-xmark"></i></a>
            </div>

            <div style="margin-bottom: 1.5rem; font-size: 0.9rem; display: flex; flex-direction: column; gap: 0.4rem;">
                <div><strong>Sipariş Tarihi:</strong> <fmt:formatDate value="${selectedOrder.orderDate}" pattern="dd MMMM yyyy, HH:mm"/></div>
                <div><strong>Mevcut Durum:</strong> 
                    <c:set var="statusClass" value="" />
                    <c:choose>
                        <c:when test="${selectedOrder.status == 'Beklemede'}"><c:set var="statusClass" value="beklemede" /></c:when>
                        <c:when test="${selectedOrder.status == 'Hazırlanıyor'}"><c:set var="statusClass" value="hazirlaniyor" /></c:when>
                        <c:when test="${selectedOrder.status == 'Kargoya Verildi'}"><c:set var="statusClass" value="kargoya-verildi" /></c:when>
                        <c:when test="${selectedOrder.status == 'Tamamlandı'}"><c:set var="statusClass" value="tamamlandi" /></c:when>
                        <c:when test="${selectedOrder.status == 'İptal Edildi'}"><c:set var="statusClass" value="iptal-edildi" /></c:when>
                    </c:choose>
                    <span class="status-badge ${statusClass}">${selectedOrder.status}</span>
                </div>
            </div>

            <table>
                <thead>
                    <tr>
                        <th>Ürün Adı</th>
                        <th style="text-align: center;">Adet</th>
                        <th style="text-align: right;">Birim</th>
                        <th style="text-align: right;">Toplam</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="item" items="${orderItems}">
                        <tr>
                            <td><c:choose><c:when test="${item.productName != null}">${item.productName}</c:when><c:otherwise>Silinmiş Ürün</c:otherwise></c:choose></td>
                            <td style="text-align: center;">${item.quantity}</td>
                            <td style="text-align: right;"><fmt:formatNumber value="${item.unitPrice}" type="currency" currencySymbol="₺"/></td>
                            <td style="text-align: right; font-weight: 600;"><fmt:formatNumber value="${item.subtotal}" type="currency" currencySymbol="₺"/></td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>

            <div class="summary-row total" style="border-top: 1px solid var(--border-color); padding-top: 1rem; margin-top: 1rem;">
                <span>Toplam Tutar:</span>
                <span style="color: var(--primary-light);"><fmt:formatNumber value="${selectedOrder.totalAmount}" type="currency" currencySymbol="₺"/></span>
            </div>
        </div>
    </c:if>
</div>

<jsp:include page="footer.jsp" />
