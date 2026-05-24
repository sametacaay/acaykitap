<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>


<%
    if (request.getAttribute("products") == null) {
        response.sendRedirect(request.getContextPath() + "/home");
        return;
    }
%>

<!DOCTYPE html>
<html lang="tr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>AcayKitap - Ana Sayfa</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
    <style>
        body { background-color: #f8f9fa; }
        .navbar { background: linear-gradient(135deg, #2c3e50, #3498db); }
        .navbar-brand { font-size: 1.8rem; font-weight: bold; color: white !important; }
        .card { transition: transform 0.2s; border: none; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }
        .card:hover { transform: translateY(-5px); }
        .card-img-top { height: 200px; object-fit: cover; background-color: #e9ecef; }
        .badge-stock { font-size: 0.75rem; }
        .category-btn { border-radius: 20px; margin: 3px; }
        .hero { background: linear-gradient(135deg, #2c3e50, #3498db); color: white; padding: 60px 0; margin-bottom: 30px; }
        .book-icon { font-size: 8rem; color: #dee2e6; text-align: center; padding: 40px 0; }
    </style>
</head>
<body>


<nav class="navbar navbar-expand-lg navbar-dark">
    <div class="container">

        <a class="navbar-brand" href="${pageContext.request.contextPath}/home"><i class="fas fa-book-open me-2"></i>AcayKitap</a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav ms-auto align-items-center">
                <c:choose>
                    <c:when test="${not empty sessionScope.user}">
                        <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/siparislerim"><i class="fas fa-box me-1"></i>Siparişlerim</a></li>
                        <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/sepet"><i class="fas fa-shopping-cart me-1"></i>Sepet</a></li>
                        <li class="nav-item"><span class="nav-link text-white">Merhaba, ${sessionScope.user.fullName}</span></li>
                        <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/cikis"><i class="fas fa-sign-out-alt me-1"></i>Çıkış</a></li>
                    </c:when>
                    <c:otherwise>
                        <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/giris"><i class="fas fa-sign-in-alt me-1"></i>Giriş</a></li>
                        <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/kayit"><i class="fas fa-user-plus me-1"></i>Kayıt Ol</a></li>
                        <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/sepet"><i class="fas fa-shopping-cart me-1"></i>Sepet</a></li>
                    </c:otherwise>
                </c:choose>
            </ul>
        </div>
    </div>
</nav>


<div class="hero">
    <div class="container text-center">
        <h1><i class="fas fa-book-open me-2"></i>AcayKitap'a Hoş Geldiniz!</h1>
        <p class="lead">Binlerce kitap, tek adres. Okumak için en iyi yer.</p>
    </div>
</div>

<div class="container">


    <div class="mb-4 text-center">

        <a href="${pageContext.request.contextPath}/home" class="btn btn-outline-primary category-btn ${empty param.kategori ? 'active' : ''}">Tümü</a>
        <c:forEach var="category" items="${categories}">

            <a href="${pageContext.request.contextPath}/home?kategori=${category.id}"
               class="btn btn-outline-primary category-btn ${selectedCategory == category.id ? 'active' : ''}">
                    ${category.name}
            </a>
        </c:forEach>
    </div>

    <!-- Ürün Listesi -->
    <div class="row">
        <c:choose>
            <c:when test="${empty products}">
                <div class="col-12 text-center">
                    <div class="book-icon"><i class="fas fa-book"></i></div>
                    <h4 class="text-muted">Bu kategoride kitap bulunamadı.</h4>
                </div>
            </c:when>
            <c:otherwise>
                <c:forEach var="product" items="${products}">
                    <div class="col-md-4 col-lg-3 mb-4">
                        <div class="card h-100">


                            <a href="${pageContext.request.contextPath}/urun?id=${product.id}" class="text-decoration-none">
                                <c:choose>
                                    <c:when test="${not empty product.imageUrl}">
                                        <img src="${pageContext.request.contextPath}/images/${product.imageUrl}" class="card-img-top" alt="${product.name}" style="height: 250px; width: 100%; object-fit: contain; background-color: white; padding: 10px;">
                                    </c:when>
                                    <c:otherwise>
                                        <div class="book-icon p-0" style="height: 250px; display: flex; align-items: center; justify-content: center; background-color: #f8f9fa;">
                                            <i class="fas fa-book" style="font-size:5rem; color:#adb5bd;"></i>
                                        </div>
                                    </c:otherwise>
                                </c:choose>
                            </a>

                            <div class="card-body d-flex flex-column">
                                <span class="badge bg-secondary mb-2" style="width:fit-content">${product.categoryName}</span>


                                <a href="${pageContext.request.contextPath}/urun?id=${product.id}" class="text-decoration-none text-reset flex-grow-1 d-flex flex-column">
                                    <h6 class="card-title fw-bold text-dark">${product.name}</h6>
                                    <p class="card-text text-muted small flex-grow-1">${product.description}</p>
                                </a>

                                <div class="d-flex justify-content-between align-items-center mt-2">
                                    <span class="fw-bold text-primary fs-5">
                                        <fmt:formatNumber value="${product.price}" type="number" minFractionDigits="2" maxFractionDigits="2"/> ₺
                                    </span>
                                    <c:choose>
                                        <c:when test="${product.stock > 0}">
                                            <span class="badge bg-success">Stokta Var</span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="badge bg-danger">Stokta Yok</span>
                                        </c:otherwise>
                                    </c:choose>
                                </div>
                                <div class="mt-3 d-flex gap-2">

                                    <a href="${pageContext.request.contextPath}/urun?id=${product.id}" class="btn btn-outline-primary btn-sm flex-grow-1">Detay</a>
                                    <c:if test="${product.stock > 0}">
                                        <form action="${pageContext.request.contextPath}/sepet" method="post">
                                            <input type="hidden" name="action" value="ekle">
                                            <input type="hidden" name="productId" value="${product.id}">
                                            <input type="hidden" name="quantity" value="1">
                                            <button type="submit" class="btn btn-primary btn-sm"><i class="fas fa-cart-plus"></i></button>
                                        </form>
                                    </c:if>
                                </div>
                            </div>
                        </div>
                    </div>
                </c:forEach>
            </c:otherwise>
        </c:choose>
    </div>
</div>

<footer class="bg-dark text-white text-center py-4 mt-5">
    <p class="mb-0">© 2024 AcayKitap - Tüm hakları saklıdır.</p>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>