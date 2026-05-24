<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>


<%
    if (request.getAttribute("product") == null) {
        response.sendRedirect(request.getContextPath() + "/home");
        return;
    }
%>

<!DOCTYPE html>
<html lang="tr">
<head>
    <meta charset="UTF-8">
    <title>AcayKitap - ${product.name}</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
    <style>
        body { background-color: #f8f9fa; }
        .navbar { background: linear-gradient(135deg, #2c3e50, #3498db); }
        .navbar-brand { font-size: 1.8rem; font-weight: bold; color: white !important; }
        .book-cover { background: linear-gradient(135deg, #667eea, #764ba2); border-radius: 10px; display: flex; align-items: center; justify-content: center; height: 500px; }
    </style>
</head>
<body>

<nav class="navbar navbar-expand-lg navbar-dark">
    <div class="container">
        <a class="navbar-brand" href="${pageContext.request.contextPath}/home"><i class="fas fa-book-open me-2"></i>AcayKitap</a>
        <div class="collapse navbar-collapse">
            <ul class="navbar-nav ms-auto align-items-center">
                <c:choose>
                    <c:when test="${not empty sessionScope.user}">
                        <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/siparislerim"><i class="fas fa-box me-1"></i>Siparişlerim</a></li>
                        <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/sepet"><i class="fas fa-shopping-cart me-1"></i>Sepet</a></li>
                        <li class="nav-item"><span class="nav-link text-white">Merhaba, ${sessionScope.user.fullName}</span></li>
                        <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/cikis">Çıkış</a></li>
                    </c:when>
                    <c:otherwise>
                        <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/giris">Giriş</a></li>
                        <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/kayit">Kayıt Ol</a></li>
                        <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/sepet"><i class="fas fa-shopping-cart me-1"></i>Sepet</a></li>
                    </c:otherwise>
                </c:choose>
            </ul>
        </div>
    </div>
</nav>

<div class="container mt-5">
    <nav aria-label="breadcrumb" class="mb-4">
        <ol class="breadcrumb">
            <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/home" class="text-decoration-none">Ana Sayfa</a></li>
            <li class="breadcrumb-item active">${product.name}</li>
        </ol>
    </nav>

    <div class="row">
        <div class="col-md-4">
            <c:choose>
                <c:when test="${not empty product.imageUrl}">
                    <img src="${pageContext.request.contextPath}/images/${product.imageUrl}" class="img-fluid rounded shadow-sm" alt="${product.name}" style="max-height: 500px; width: 100%; object-fit: contain; background-color: white; padding: 20px;">
                </c:when>
                <c:otherwise>
                    <div class="book-cover shadow-sm">
                        <i class="fas fa-book" style="font-size: 8rem; color: white; opacity: 0.8;"></i>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>

        <div class="col-md-8">
            <span class="badge bg-secondary mb-2 px-3 py-2">${product.categoryName}</span>
            <h2 class="fw-bold mt-2">${product.name}</h2>
            <p class="text-muted fs-5 mt-3">${product.description}</p>

            <hr class="my-4">

            <div class="row mb-4 align-items-center">
                <div class="col-6">
                    <h3 class="text-primary fw-bold mb-0">
                        <fmt:formatNumber value="${product.price}" type="number" minFractionDigits="2" maxFractionDigits="2"/> ₺
                    </h3>
                </div>
                <div class="col-6 text-end">
                    <c:choose>
                        <c:when test="${product.stock > 0}">
                            <span class="badge bg-success fs-6 px-3 py-2">Stokta Var (${product.stock} adet)</span>
                        </c:when>
                        <c:otherwise>
                            <span class="badge bg-danger fs-6 px-3 py-2">Stokta Yok</span>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>

            <c:choose>
                <c:when test="${product.stock > 0}">
                    <form action="${pageContext.request.contextPath}/sepet" method="post" class="d-flex gap-3 align-items-center bg-white p-4 rounded shadow-sm border">
                        <input type="hidden" name="action" value="ekle">
                        <input type="hidden" name="productId" value="${product.id}">
                        <div class="d-flex align-items-center gap-2">
                            <label class="fw-bold mb-0">Adet:</label>
                            <input type="number" name="quantity" value="1" min="1" max="${product.stock}" class="form-control" style="width: 90px; text-align: center;">
                        </div>
                        <button type="submit" class="btn btn-primary btn-lg flex-grow-1">
                            <i class="fas fa-cart-plus me-2"></i>Sepete Ekle
                        </button>
                    </form>
                </c:when>
                <c:otherwise>
                    <div class="bg-light p-4 rounded border text-center">
                        <button class="btn btn-secondary btn-lg" disabled>
                            <i class="fas fa-ban me-2"></i>Maalesef Stokta Yok
                        </button>
                    </div>
                </c:otherwise>
            </c:choose>

            <div class="mt-4">
                <!-- LİNK DÜZELTİLDİ -->
                <a href="${pageContext.request.contextPath}/home" class="btn btn-outline-secondary">
                    <i class="fas fa-arrow-left me-2"></i>Alışverişe Devam Et
                </a>
            </div>
        </div>
    </div>
</div>

<footer class="bg-dark text-white text-center py-4 mt-5">
    <p class="mb-0">© 2024 AcayKitap - Tüm hakları saklıdır.</p>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>