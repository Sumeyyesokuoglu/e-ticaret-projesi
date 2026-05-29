<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<c:set var="pageTitle" value="Yönetici Paneli - Özet" scope="request" />
<c:set var="activePage" value="admin-orders" scope="request" />
<c:set var="activeAdminPage" value="dashboard" scope="request" />

<jsp:include page="../header.jsp" />

<jsp:include page="admin-nav.jsp" />

<h2>Sistem Özeti</h2>
<p style="color: var(--text-muted); margin-bottom: 2rem;">Uygulamanın genel durumunu ve istatistiklerini buradan takip edebilirsiniz.</p>

<div class="admin-metrics">
    <div class="metric-card info">
        <span class="metric-title">Toplam Ürün</span>
        <span class="metric-value">${productCount}</span>
    </div>
    
    <div class="metric-card secondary">
        <span class="metric-title">Toplam Kategori</span>
        <span class="metric-value">${categoryCount}</span>
    </div>
    
    <div class="metric-card success">
        <span class="metric-title">Toplam Müşteri</span>
        <span class="metric-value">${userCount}</span>
    </div>
    
    <div class="metric-card info">
        <span class="metric-title">Toplam Sipariş</span>
        <span class="metric-value">${orderCount}</span>
    </div>
    
    <div class="metric-card warning">
        <span class="metric-title">Bekleyen Sipariş</span>
        <span class="metric-value">${pendingOrderCount}</span>
    </div>
</div>

<div style="display: flex; gap: 2rem; margin-top: 3rem; flex-wrap: wrap;">
    <div style="flex: 1; min-width: 300px; padding: 2rem; background: var(--surface); border-radius: 12px; border: 1px solid var(--border);">
        <h3 style="margin-bottom: 1rem; font-size: 1.1rem; color: var(--text-main);">Sistem İstatistikleri</h3>
        <canvas id="barChart"></canvas>
    </div>
    <div style="flex: 1; min-width: 300px; padding: 2rem; background: var(--surface); border-radius: 12px; border: 1px solid var(--border); display: flex; flex-direction: column; align-items: center;">
        <h3 style="margin-bottom: 1rem; font-size: 1.1rem; color: var(--text-main); align-self: flex-start;">Sipariş Durumları</h3>
        <c:choose>
            <c:when test="${orderCount > 0}">
                <div style="width: 100%; max-width: 250px;">
                    <canvas id="pieChart"></canvas>
                </div>
            </c:when>
            <c:otherwise>
                <div style="display: flex; flex-direction: column; align-items: center; justify-content: center; height: 100%; color: var(--text-muted); padding-top: 2rem;">
                    <i class="fa-solid fa-box-open" style="font-size: 4rem; margin-bottom: 1rem; opacity: 0.2;"></i>
                    <p>Henüz sistemde sipariş bulunmuyor.</p>
                </div>
            </c:otherwise>
        </c:choose>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
<script>
    document.addEventListener("DOMContentLoaded", function() {
        Chart.defaults.color = '#a1a1aa';
        Chart.defaults.font.family = 'Inter, sans-serif';

        new Chart(document.getElementById('barChart'), {
            type: 'bar',
            data: {
                labels: ['Ürünler', 'Kategoriler', 'Müşteriler', 'Siparişler'],
                datasets: [{
                    label: 'Adet',
                    data: [${productCount}, ${categoryCount}, ${userCount}, ${orderCount}],
                    backgroundColor: ['#8b5cf6', '#3b82f6', '#10b981', '#f59e0b'],
                    borderRadius: 6
                }]
            },
            options: { responsive: true, plugins: { legend: { display: false } } }
        });

        <c:if test="${orderCount > 0}">
        new Chart(document.getElementById('pieChart'), {
            type: 'doughnut',
            data: {
                labels: ['Bekleyen', 'Diğer'],
                datasets: [{
                    data: [${pendingOrderCount}, ${orderCount - pendingOrderCount}],
                    backgroundColor: ['#f59e0b', '#3b82f6'],
                    borderWidth: 0
                }]
            },
            options: { responsive: true }
        });
        </c:if>
    });
</script>

<jsp:include page="../footer.jsp" />
