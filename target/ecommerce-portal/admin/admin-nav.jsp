<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<div class="cart-table-card" style="margin-bottom: 2rem; padding: 1rem;">
    <div style="display: flex; gap: 1rem; flex-wrap: wrap; align-items: center;">
        <span style="font-weight: 700; color: var(--secondary); margin-right: 1rem;"><i class="fa-solid fa-screwdriver-wrench"></i> Admin Panel:</span>
        <a href="${pageContext.request.contextPath}/admin/dashboard" class="btn btn-secondary ${activeAdminPage == 'dashboard' ? 'btn-primary' : ''}" style="padding: 0.5rem 1rem; font-size: 0.9rem;">
            <i class="fa-solid fa-chart-line"></i> Özet Panel
        </a>
        <a href="${pageContext.request.contextPath}/admin/products" class="btn btn-secondary ${activeAdminPage == 'products' ? 'btn-primary' : ''}" style="padding: 0.5rem 1rem; font-size: 0.9rem;">
            <i class="fa-solid fa-laptop-code"></i> Ürün Yönetimi
        </a>
        <a href="${pageContext.request.contextPath}/admin/categories" class="btn btn-secondary ${activeAdminPage == 'categories' ? 'btn-primary' : ''}" style="padding: 0.5rem 1rem; font-size: 0.9rem;">
            <i class="fa-solid fa-tags"></i> Kategori Yönetimi
        </a>
        <a href="${pageContext.request.contextPath}/admin/orders" class="btn btn-secondary ${activeAdminPage == 'orders' ? 'btn-primary' : ''}" style="padding: 0.5rem 1rem; font-size: 0.9rem;">
            <i class="fa-solid fa-receipt"></i> Sipariş Yönetimi
        </a>
        <a href="${pageContext.request.contextPath}/admin/orders?action=users" class="btn btn-secondary ${activeAdminPage == 'users' ? 'btn-primary' : ''}" style="padding: 0.5rem 1rem; font-size: 0.9rem;">
            <i class="fa-solid fa-users"></i> Müşteriler
        </a>
    </div>
</div>
