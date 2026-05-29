<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="tr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${pageTitle != null ? pageTitle : "E-Ticaret Portalı"}</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body>
    <header>
        <nav class="navbar">
            <a href="${pageContext.request.contextPath}/home" class="nav-brand">
                <i class="fa-solid fa-store"></i> MegaShop
            </a>
            
            <ul class="nav-links">
                <li><a href="${pageContext.request.contextPath}/home" class="nav-link ${activePage == 'home' ? 'active' : ''}"><i class="fa-solid fa-house"></i> Ana Sayfa</a></li>
                
                <c:choose>
                    <c:when test="${sessionScope.admin != null}">
                        <li><a href="${pageContext.request.contextPath}/admin/orders" class="nav-link ${activePage == 'admin-orders' ? 'active' : ''}"><i class="fa-solid fa-gauge"></i> Yönetici Paneli</a></li>
                        <li><span class="nav-link" style="color: var(--text-light);"><i class="fa-solid fa-user-shield"></i> Admin: ${sessionScope.admin.fullName}</span></li>
                        <li><a href="${pageContext.request.contextPath}/login?action=logout" class="nav-link" style="color: var(--danger);"><i class="fa-solid fa-right-from-bracket"></i> Çıkış</a></li>
                    </c:when>
                    <c:otherwise>
                        <c:choose>
                            <c:when test="${sessionScope.user != null}">
                                <li><a href="${pageContext.request.contextPath}/orders" class="nav-link ${activePage == 'my-orders' ? 'active' : ''}"><i class="fa-solid fa-box-open"></i> Siparişlerim</a></li>
                                <li><span class="nav-link" style="color: var(--text-light);"><i class="fa-solid fa-user"></i> ${sessionScope.user.fullName}</span></li>
                                <li><a href="${pageContext.request.contextPath}/login?action=logout" class="nav-link" style="color: var(--danger);"><i class="fa-solid fa-right-from-bracket"></i> Çıkış</a></li>
                            </c:when>
                            <c:otherwise>
                                <li><a href="${pageContext.request.contextPath}/login" class="nav-link ${activePage == 'login' ? 'active' : ''}"><i class="fa-solid fa-right-to-bracket"></i> Giriş Yap</a></li>
                                <li><a href="${pageContext.request.contextPath}/register" class="nav-link ${activePage == 'register' ? 'active' : ''}"><i class="fa-solid fa-user-plus"></i> Kayıt Ol</a></li>
                            </c:otherwise>
                        </c:choose>
                        
                        <li>
                            <c:set var="headerFavUrl" value="${pageContext.request.contextPath}/home?showFavorites=true"/>
                            <c:if test="${empty sessionScope.user and empty sessionScope.admin}">
                                <c:set var="headerFavUrl" value="${pageContext.request.contextPath}/login"/>
                            </c:if>
                            <a href="${headerFavUrl}" class="nav-link cart-btn" style="margin-right: 8px;">
                                <i class="fa-solid fa-heart" style="color: #f87171;"></i> Favorilerim
                            </a>
                        </li>
                        <li>
                            <a href="${pageContext.request.contextPath}/cart" class="nav-link cart-btn ${activePage == 'cart' ? 'active' : ''}">
                                <i class="fa-solid fa-shopping-cart"></i> Sepet
                                <span class="badge">${sessionScope.cart != null ? sessionScope.cart.itemCount : 0}</span>
                            </a>
                        </li>
                    </c:otherwise>
                </c:choose>
            </ul>
        </nav>
    </header>
    <main class="container">