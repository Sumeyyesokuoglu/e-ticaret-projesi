<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<!DOCTYPE html>
<html lang="tr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>MegaShop</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Syne:wght@400;500;600;700;800&family=DM+Sans:wght@300;400;500&display=swap" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">

    <style>
        :root {
            --bg:          #0d0d0f;
            --surface:     #141418;
            --surface-2:   #1c1c22;
            --border:      rgba(255,255,255,0.07);
            --border-hover:rgba(255,255,255,0.14);
            --accent:      #8b5cf6; /* Modern Violet */
            --accent-dim:  #7c3aed; /* Darker Violet */
            --text-primary:#f0eff5;
            --text-muted:  #6b6a72;
            --text-sub:    #9998a2;
            --radius-sm:   8px;
            --radius-md:   14px;
            --radius-lg:   20px;
            --font-display:'Syne', sans-serif;
            --font-body:   'DM Sans', sans-serif;
            --nav-h:       66px;
        }

        *, *::before, *::after { box-sizing: border-box; margin: 0; padding: 0; }

        html { scroll-behavior: smooth; }

        body {
            background: var(--bg);
            color: var(--text-primary);
            font-family: var(--font-body);
            font-size: 14px;
            line-height: 1.6;
            -webkit-font-smoothing: antialiased;
        }

        /* ─── NOISE TEXTURE OVERLAY ─── */
        body::before {
            content: '';
            position: fixed;
            inset: 0;
            background-image: url("data:image/svg+xml,%3Csvg viewBox='0 0 200 200' xmlns='http://www.w3.org/2000/svg'%3E%3Cfilter id='n'%3E%3CfeTurbulence type='fractalNoise' baseFrequency='0.9' numOctaves='4' stitchTiles='stitch'/%3E%3C/filter%3E%3Crect width='100%25' height='100%25' filter='url(%23n)' opacity='0.04'/%3E%3C/svg%3E");
            pointer-events: none;
            z-index: 999;
            opacity: 0.6;
        }

        /* ─── NAVBAR ─── */
        .navbar {
            height: var(--nav-h);
            background: rgba(13,13,15,0.85);
            backdrop-filter: blur(20px);
            -webkit-backdrop-filter: blur(20px);
            border-bottom: 1px solid var(--border);
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding: 0 32px;
            position: sticky;
            top: 0;
            z-index: 100;
        }

        .navbar-brand {
            font-family: var(--font-display);
            font-size: 20px;
            font-weight: 800;
            letter-spacing: -0.5px;
            color: var(--text-primary);
            text-decoration: none;
            display: flex;
            align-items: center;
            gap: 6px;
        }
        .navbar-brand .dot {
            width: 8px;
            height: 8px;
            background: var(--accent);
            border-radius: 50%;
            display: inline-block;
            margin-bottom: 1px;
        }

        .search-wrap {
            flex: 1;
            max-width: 440px;
            position: relative;
            margin: 0 24px;
        }
        .search-wrap input[type="text"] {
            width: 100%;
            height: 40px;
            background: var(--surface-2);
            border: 1px solid var(--border);
            border-radius: 40px;
            padding: 0 42px 0 18px;
            font-family: var(--font-body);
            font-size: 13px;
            color: var(--text-primary);
            outline: none;
            transition: border-color 0.2s, background 0.2s;
        }
        .search-wrap input::placeholder { color: var(--text-muted); }
        .search-wrap input:focus {
            border-color: var(--accent);
            background: var(--surface);
        }
        .search-wrap button {
            position: absolute;
            right: 14px;
            top: 50%;
            transform: translateY(-50%);
            background: none;
            border: none;
            color: var(--text-muted);
            font-size: 15px;
            cursor: pointer;
            transition: color 0.15s;
        }
        .search-wrap button:hover { color: var(--accent); }

        .nav-right { display: flex; align-items: center; gap: 10px; }

        .btn-cart {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            height: 40px;
            padding: 0 18px;
            background: var(--surface-2);
            border: 1px solid var(--border);
            border-radius: 40px;
            color: var(--text-primary);
            font-family: var(--font-body);
            font-size: 13px;
            font-weight: 500;
            text-decoration: none;
            transition: border-color 0.2s, background 0.2s;
            white-space: nowrap;
        }
        .btn-cart:hover { border-color: var(--border-hover); background: var(--surface); }

        .cart-badge {
            width: 20px;
            height: 20px;
            background: var(--accent);
            border-radius: 50%;
            font-size: 10px;
            font-weight: 700;
            color: #0d0d0f;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        /* ─── HERO STRIP ─── */
        .hero-strip {
            background: var(--surface);
            border-bottom: 1px solid var(--border);
            padding: 40px 32px 36px;
            max-width: 1200px;
            margin: 0 auto;
        }
        .hero-eyebrow {
            font-family: var(--font-display);
            font-size: 10px;
            font-weight: 700;
            letter-spacing: 0.15em;
            text-transform: uppercase;
            color: var(--accent);
            margin-bottom: 8px;
        }
        .hero-title {
            font-family: var(--font-display);
            font-size: clamp(28px, 4vw, 46px);
            font-weight: 800;
            letter-spacing: -1.5px;
            line-height: 1.05;
            color: var(--text-primary);
        }
        .hero-title em {
            font-style: normal;
            color: var(--accent);
        }

        /* ─── PAGE WRAPPER ─── */
        .page-wrapper {
            display: flex;
            gap: 0;
            max-width: 1200px;
            margin: 0 auto;
        }

        /* ─── SIDEBAR ─── */
        .sidebar {
            width: 220px;
            flex-shrink: 0;
            border-right: 1px solid var(--border);
            padding: 28px 20px 40px;
            position: sticky;
            top: var(--nav-h);
            height: calc(100vh - var(--nav-h));
            overflow-y: auto;
        }
        .sidebar::-webkit-scrollbar { width: 0; }

        .sidebar-label {
            font-family: var(--font-display);
            font-size: 10px;
            font-weight: 700;
            letter-spacing: 0.12em;
            text-transform: uppercase;
            color: var(--text-muted);
            margin-bottom: 14px;
            padding-left: 12px;
        }

        .cat-link {
            display: flex;
            align-items: center;
            gap: 10px;
            padding: 9px 12px;
            border-radius: var(--radius-sm);
            font-size: 13px;
            color: var(--text-sub);
            text-decoration: none;
            margin-bottom: 2px;
            transition: background 0.15s, color 0.15s;
            position: relative;
        }
        .cat-link:hover { background: var(--surface-2); color: var(--text-primary); }
        .cat-link.active {
            background: rgba(232,255,71,0.08);
            color: var(--accent);
            font-weight: 600;
        }
        .cat-link.active::before {
            content: '';
            position: absolute;
            left: 0;
            top: 50%;
            transform: translateY(-50%);
            width: 3px;
            height: 18px;
            background: var(--accent);
            border-radius: 0 3px 3px 0;
        }

        /* ─── MAIN ─── */
        .main {
            flex: 1;
            min-width: 0;
            padding: 28px 28px 60px;
        }

        .sort-bar {
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin-bottom: 22px;
        }
        .results-count {
            font-size: 12px;
            color: var(--text-muted);
            letter-spacing: 0.03em;
        }

        /* ─── PRODUCT GRID ─── */
        .product-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 14px;
        }

        @media (max-width: 1024px) { .product-grid { grid-template-columns: repeat(2, 1fr); } }
        @media (max-width: 768px) {
            .page-wrapper { flex-direction: column; }
            .sidebar { width: 100%; height: auto; position: static; border-right: none; border-bottom: 1px solid var(--border); padding: 20px; }
            .hero-strip { padding: 28px 20px; }
            .main { padding: 20px; }
        }
        @media (max-width: 480px) { .product-grid { grid-template-columns: 1fr; } }

        /* ─── PRODUCT CARD ─── */
        .p-card {
            background: var(--surface);
            border: 1px solid var(--border);
            border-radius: var(--radius-lg);
            overflow: hidden;
            display: flex;
            flex-direction: column;
            transition: border-color 0.2s, transform 0.2s, box-shadow 0.2s;
            cursor: pointer;
        }
        .p-card:hover {
            border-color: var(--accent);
            transform: translateY(-4px);
            box-shadow: 0 12px 40px rgba(0,0,0,0.5), 0 0 0 1px rgba(139,92,246,0.2);
        }

        .p-img-wrap {
            aspect-ratio: 1;
            background: linear-gradient(135deg, rgba(255,255,255,0.03) 0%, rgba(255,255,255,0.0) 100%);
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 24px;
            overflow: hidden;
            position: relative;
            border-bottom: 1px solid rgba(255,255,255,0.02);
        }
        .p-img-wrap::after {
            content: '';
            position: absolute;
            inset: 0;
            background: radial-gradient(circle at 50% 50%, rgba(139, 92, 246, 0.08) 0%, transparent 60%);
            opacity: 0;
            transition: opacity 0.5s ease;
            pointer-events: none;
        }
        .p-card:hover .p-img-wrap::after { opacity: 1; }
        
        .p-img-wrap img {
            max-width: 100%;
            max-height: 100%;
            object-fit: contain;
            display: block;
            transition: transform 0.6s cubic-bezier(0.16, 1, 0.3, 1), filter 0.6s ease;
            filter: drop-shadow(0 10px 15px rgba(0,0,0,0.3));
        }
        .p-card:hover .p-img-wrap img { 
            transform: scale(1.1) translateY(-4px); 
            filter: drop-shadow(0 15px 25px rgba(0,0,0,0.5));
        }

        .p-body {
            padding: 16px;
            display: flex;
            flex-direction: column;
            flex: 1;
        }

        .p-category {
            font-family: var(--font-display);
            font-size: 10px;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 0.1em;
            color: var(--accent);
            margin-bottom: 5px;
            opacity: 0.8;
        }

        .p-name {
            font-family: var(--font-display);
            font-size: 14px;
            font-weight: 600;
            color: var(--text-primary);
            line-height: 1.35;
            margin-bottom: 5px;
            display: -webkit-box;
            -webkit-line-clamp: 2;
            -webkit-box-orient: vertical;
            overflow: hidden;
            height: 38px;
        }

        .p-desc {
            font-size: 11.5px;
            color: var(--text-muted);
            margin-bottom: 14px;
            white-space: nowrap;
            overflow: hidden;
            text-overflow: ellipsis;
        }

        .p-meta {
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin-top: auto;
            padding-bottom: 12px;
        }

        .p-price {
            font-family: var(--font-display);
            font-size: 18px;
            font-weight: 700;
            color: var(--text-primary);
            letter-spacing: -0.5px;
        }

        .badge-stock-ok {
            font-size: 10px;
            font-weight: 600;
            background: rgba(74,222,128,0.1);
            color: #4ade80;
            border: 1px solid rgba(74,222,128,0.2);
            padding: 3px 9px;
            border-radius: 20px;
            letter-spacing: 0.02em;
        }
        .badge-stock-no {
            font-size: 10px;
            font-weight: 600;
            background: rgba(248,113,113,0.1);
            color: #f87171;
            border: 1px solid rgba(248,113,113,0.2);
            padding: 3px 9px;
            border-radius: 20px;
        }

        .p-actions {
            display: flex;
            gap: 8px;
        }

        .btn-detail {
            width: 38px;
            height: 38px;
            background: var(--surface-2);
            border: 1px solid var(--border);
            border-radius: var(--radius-sm);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 16px;
            color: var(--text-sub);
            text-decoration: none;
            flex-shrink: 0;
            transition: all 0.15s;
        }
        .btn-detail:hover {
            background: rgba(232,255,71,0.08);
            border-color: rgba(232,255,71,0.3);
            color: var(--accent);
        }

        .btn-add-cart {
            flex: 1;
            height: 38px;
            background: var(--accent);
            border: none;
            border-radius: var(--radius-sm);
            font-family: var(--font-display);
            font-size: 12px;
            font-weight: 700;
            letter-spacing: 0.03em;
            color: #0d0d0f;
            cursor: pointer;
            transition: background 0.15s, transform 0.1s;
        }
        .btn-add-cart:hover:not(:disabled) {
            background: var(--accent-dim);
            transform: scale(0.98);
        }
        .btn-add-cart:active:not(:disabled) { transform: scale(0.95); }
        .btn-add-cart:disabled {
            background: var(--surface-2);
            color: var(--text-muted);
            cursor: not-allowed;
            border: 1px solid var(--border);
        }

        /* ─── EMPTY STATE ─── */
        .empty-state {
            grid-column: 1 / -1;
            text-align: center;
            padding: 80px 20px;
            background: var(--surface);
            border: 1px solid var(--border);
            border-radius: var(--radius-lg);
        }
        .empty-state i {
            font-size: 40px;
            color: var(--text-muted);
            display: block;
            margin-bottom: 12px;
        }
        .empty-state p { font-size: 13px; color: var(--text-muted); }

        /* ─── DIVIDER ─── */
        .divider {
            height: 1px;
            background: var(--border);
            margin: 0 32px;
        }
        .pagination {
            display: flex;
            justify-content: center;
            gap: 10px;
            margin-top: 40px;
        }
        .page-link {
            padding: 8px 16px;
            background: var(--surface-light);
            border-radius: 8px;
            color: var(--text-main);
            text-decoration: none;
            transition: all 0.2s;
            font-weight: 500;
        }
        .page-link:hover, .page-link.active {
            background: var(--primary);
            color: white;
        }
    </style>
</head>
<body>

    <nav class="navbar">
        <a class="navbar-brand" href="${pageContext.request.contextPath}/home">
            Mega<span style="color:var(--accent)">Shop</span><span class="dot"></span>
        </a>

        <form class="search-wrap" action="${pageContext.request.contextPath}/home" method="GET">
            <input type="text" name="query" placeholder="Ürün veya kategori arayın..." value="${param.query}">
            <button type="submit" title="Ara"><i class="bi bi-search"></i></button>
        </form>

        <div class="nav-right">
            <a href="${pageContext.request.contextPath}/home" class="btn-cart">
                <i class="bi bi-house"></i> Ana Sayfa
            </a>
            <c:choose>
                <c:when test="${not empty sessionScope.admin}">
                    <a href="${pageContext.request.contextPath}/admin/orders?action=dashboard" class="btn-cart" style="border-color: var(--accent); color: var(--accent);">
                        <i class="bi bi-shield-lock"></i> Panel
                    </a>
                    <a href="${pageContext.request.contextPath}/login?action=logout" class="btn-cart" style="border-color: rgba(248,113,113,0.3); color: #f87171;">
                        <i class="bi bi-box-arrow-right"></i> Çıkış
                    </a>
                </c:when>
                <c:when test="${not empty sessionScope.user}">
                    <span style="font-size: 13px; color: var(--text-sub); display: inline-flex; align-items: center; gap: 5px; margin-right: 4px;">
                        <i class="bi bi-person" style="color: var(--accent)"></i> ${sessionScope.user.fullName}
                    </span>
                    <a href="${pageContext.request.contextPath}/orders" class="btn-cart">
                        <i class="bi bi-receipt"></i> Siparişlerim
                    </a>
                    <a href="${pageContext.request.contextPath}/login?action=logout" class="btn-cart" style="border-color: rgba(248,113,113,0.3); color: #f87171;">
                        <i class="bi bi-box-arrow-right"></i> Çıkış
                    </a>
                </c:when>
                <c:otherwise>
                    <a href="${pageContext.request.contextPath}/login" class="btn-cart">
                        <i class="bi bi-box-arrow-in-right"></i> Giriş Yap
                    </a>
                    <a href="${pageContext.request.contextPath}/register" class="btn-cart">
                        <i class="bi bi-person-plus"></i> Kayıt Ol
                    </a>
                </c:otherwise>
            </c:choose>

            <c:set var="favUrl" value="${pageContext.request.contextPath}/home?showFavorites=true"/>
            <c:if test="${empty sessionScope.user and empty sessionScope.admin}">
                <c:set var="favUrl" value="${pageContext.request.contextPath}/login"/>
            </c:if>
            <a href="${favUrl}" class="btn-cart">
                <i class="bi bi-heart-fill" style="color:#f87171; font-size:15px"></i> Favorilerim
            </a>
            <a href="${pageContext.request.contextPath}/cart" class="btn-cart">
                <i class="bi bi-bag" style="font-size:15px"></i>
                Sepet
                <c:if test="${not empty sessionScope.cart && sessionScope.cart.itemCount > 0}">
                    <span class="cart-badge">${sessionScope.cart.itemCount}</span>
                </c:if>
            </a>
        </div>
    </nav>

    <div style="max-width:1200px; margin:0 auto;">
        <div class="hero-strip">
            <div class="hero-eyebrow">ALIŞVERİŞİN YENİ ADRESİ</div>
            <div class="hero-title">
                En iyi <em>fiyatlar,</em><br>en hızlı teslimat.
            </div>
        </div>
        <div class="divider"></div>
    </div>

    <div class="page-wrapper">

        <aside class="sidebar">
            <div class="sidebar-label">Kategoriler</div>

            <a href="${pageContext.request.contextPath}/home"
               class="cat-link ${empty param.category ? 'active' : ''}">
                <i class="bi bi-grid-3x3-gap" style="font-size:13px; opacity:0.7"></i>
                Tüm Ürünler
            </a>

            <c:forEach var="cat" items="${categories}">
                <a href="${pageContext.request.contextPath}/home?category=${cat.id}"
                   class="cat-link ${param.category == cat.id ? 'active' : ''}">
                    <i class="bi bi-chevron-right" style="font-size:11px; opacity:0.5"></i>
                    ${cat.name}
                </a>
            </c:forEach>
        </aside>

        <main class="main">

            <div class="sort-bar">
                <p class="results-count">Ürünler listeleniyor</p>
            </div>

            <div class="product-grid">
                <c:choose>
                    <c:when test="${not empty products}">
                        <c:forEach var="product" items="${products}">
                            <div class="p-card">

                                <div class="p-img-wrap">
                                    <c:choose>
                                        <c:when test="${not empty product.imageUrl}">
                                            <img src="${product.imageUrl}" alt="${product.name}" loading="lazy">
                                        </c:when>
                                        <c:otherwise>
                                            <img src="https://placeholder.co/400x400/1c1c22/6b6a72?text=+" alt="${product.name}" loading="lazy">
                                        </c:otherwise>
                                    </c:choose>
                                </div>

                                <div class="p-body">
                                    <div class="p-category">${product.categoryName}</div>
                                    <div class="p-name">${product.name}</div>
                                    <div class="p-desc">${product.description}</div>

                                    <div class="p-meta">
                                        <span class="p-price">
                                            <fmt:formatNumber value="${product.price}" type="currency"
                                                              currencySymbol="₺" maxFractionDigits="2"/>
                                        </span>
                                        <c:choose>
                                            <c:when test="${product.stock > 0}">
                                                <span class="badge-stock-ok">${product.stock} adet</span>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="badge-stock-no">Stokta Yok</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </div>

                                    <div class="p-actions">
                                        <a href="${pageContext.request.contextPath}/products?action=detail&id=${product.id}"
                                           class="btn-detail" title="Ürün Detayı">
                                            <i class="bi bi-eye"></i>
                                        </a>
                                        <c:choose>
                                            <c:when test="${param.showFavorites == 'true'}">
                                                <button type="button" class="btn-detail btn-fav" onclick="removeFavoriteAndReload(${product.id})" title="Favorilerden Sil" style="cursor:pointer; color: #f87171; border-color: rgba(248,113,113,0.3);">
                                                    <i class="bi bi-trash"></i>
                                                </button>
                                            </c:when>
                                            <c:otherwise>
                                                <button type="button" class="btn-detail btn-fav" onclick="toggleFavorite(${product.id}, this)" title="Favorilere Ekle/Çıkar" style="cursor:pointer;">
                                                    <i class="bi bi-heart${sessionScope.favorites != null && sessionScope.favorites.contains(product.id) ? '-fill' : ''}" style="color: ${sessionScope.favorites != null && sessionScope.favorites.contains(product.id) ? '#f87171' : 'var(--text-sub)'};"></i>
                                                </button>
                                            </c:otherwise>
                                        </c:choose>
                                        <form action="${pageContext.request.contextPath}/cart" method="POST" style="flex:1; display:flex;">
                                            <input type="hidden" name="productId" value="${product.id}">
                                            <input type="hidden" name="action" value="add">
                                            <button type="submit" class="btn-add-cart" ${product.stock == 0 ? 'disabled' : ''}>
                                                <c:choose>
                                                    <c:when test="${product.stock == 0}">Stokta Yok</c:when>
                                                    <c:otherwise>Sepete Ekle</c:otherwise>
                                                </c:choose>
                                            </button>
                                        </form>
                                    </div>
                                </div>

                            </div>
                        </c:forEach>
                    </c:when>
                    <c:otherwise>
                        <div class="empty-state">
                            <i class="bi bi-box-seam"></i>
                            <p>Bu kategoride henüz ürün bulunmuyor.</p>
                        </div>
                    </c:otherwise>
                </c:choose>
            </div>

        </main>
    </div>

    <c:if test="${totalPages > 1}">
        <div class="pagination">
            <c:forEach begin="1" end="${totalPages}" var="i">
                <c:url var="pageUrl" value="/home">
                    <c:if test="${not empty param.query}"><c:param name="query" value="${param.query}"/></c:if>
                    <c:if test="${not empty param.category}"><c:param name="category" value="${param.category}"/></c:if>
                    <c:if test="${not empty param.showFavorites}"><c:param name="showFavorites" value="${param.showFavorites}"/></c:if>
                    <c:param name="page" value="${i}"/>
                </c:url>
                <a href="${pageUrl}" class="page-link ${currentPage == i ? 'active' : ''}">${i}</a>
            </c:forEach>
        </div>
    </c:if>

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
                        icon.className = 'bi bi-heart-fill';
                        icon.style.color = '#f87171'; // Red color for favorite
                    } else {
                        icon.className = 'bi bi-heart';
                        icon.style.color = 'var(--text-sub)'; // Default color
                    }
                } else {
                    alert('Bir hata oluştu: ' + data.message);
                }
            })
            .catch(error => console.error('Error:', error));
        }

        function removeFavoriteAndReload(productId) {
            fetch('${pageContext.request.contextPath}/favorite', {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/x-www-form-urlencoded',
                },
                body: 'productId=' + productId
            })
            .then(response => response.json())
            .then(data => {
                if (data.status === 'success') {
                    window.location.reload();
                } else {
                    alert('Hata: ' + data.message);
                }
            })
            .catch(error => console.error('Error:', error));
        }

        document.addEventListener('DOMContentLoaded', function() {
            const searchInput = document.querySelector('input[name="query"]');
            const productCards = document.querySelectorAll('.p-card');
            
            searchInput.addEventListener('input', function(e) {
                const searchTerm = e.target.value.toLowerCase().trim();
                
                productCards.forEach(card => {
                    const name = card.querySelector('.p-name').textContent.toLowerCase();
                    const desc = card.querySelector('.p-desc').textContent.toLowerCase();
                    const category = card.querySelector('.p-category').textContent.toLowerCase();
                    
                    if (name.includes(searchTerm) || desc.includes(searchTerm) || category.includes(searchTerm)) {
                        card.style.display = 'flex';
                    } else {
                        card.style.display = 'none';
                    }
                });
            });
        });
    </script>
</body>
</html>
