<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="tr">
<head>
    <meta charset="UTF-8">
    <title>AcayKitap - Sepetim</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
    <style>
        body { background-color: #f8f9fa; }
        .navbar { background: linear-gradient(135deg, #2c3e50, #3498db); }
        .navbar-brand { font-size: 1.8rem; font-weight: bold; color: white !important; }
        .card { border: none; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }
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
                        <li class="nav-item"><a class="nav-link active" href="${pageContext.request.contextPath}/sepet"><i class="fas fa-shopping-cart me-1"></i>Sepet</a></li>
                    </c:otherwise>
                </c:choose>
            </ul>
        </div>
    </div>
</nav>

<div class="container mt-5">
    <h2 class="fw-bold mb-4"><i class="fas fa-shopping-cart me-2"></i>Sepetim</h2>

    <c:choose>
        <c:when test="${empty cart}">
            <div class="text-center py-5">
                <i class="fas fa-shopping-cart" style="font-size: 5rem; color: #dee2e6;"></i>
                <h4 class="text-muted mt-3">Sepetiniz boş!</h4>
                <a href="${pageContext.request.contextPath}/" class="btn btn-primary mt-3">
                    <i class="fas fa-arrow-left me-2"></i>Alışverişe Başla
                </a>
            </div>
        </c:when>
        <c:otherwise>
            <div class="row">
                <div class="col-md-8">
                    <div class="card">
                        <div class="card-body">
                            <table class="table table-hover align-middle">
                                <thead class="table-light">
                                <tr>
                                    <th>Kitap</th>
                                    <th>Birim Fiyat</th>
                                    <th>Adet</th>
                                    <th>Ara Toplam</th>
                                    <th></th>
                                </tr>
                                </thead>
                                <tbody>
                                <c:forEach var="item" items="${cart}">
                                    <tr>
                                        <td>
                                            <div class="d-flex align-items-center gap-2">
                                                <i class="fas fa-book text-primary fs-4"></i>
                                                <span class="fw-semibold">${item.productName}</span>
                                            </div>
                                        </td>
                                        <td><fmt:formatNumber value="${item.unitPrice}" type="number" minFractionDigits="2" maxFractionDigits="2"/> ₺</td>
                                        <td>
                                            <form action="${pageContext.request.contextPath}/sepet" method="post" class="d-flex gap-1">
                                                <input type="hidden" name="action" value="guncelle">
                                                <input type="hidden" name="productId" value="${item.productId}">
                                                <input type="number" name="quantity" value="${item.quantity}" min="1" class="form-control form-control-sm" style="width: 70px;">
                                                <button type="submit" class="btn btn-outline-secondary btn-sm"><i class="fas fa-sync"></i></button>
                                            </form>
                                        </td>
                                        <td class="fw-bold text-primary"><fmt:formatNumber value="${item.subtotal}" type="number" minFractionDigits="2" maxFractionDigits="2"/> ₺</td>
                                        <td>
                                            <form action="${pageContext.request.contextPath}/sepet" method="post">
                                                <input type="hidden" name="action" value="cikar">
                                                <input type="hidden" name="productId" value="${item.productId}">
                                                <button type="submit" class="btn btn-danger btn-sm"><i class="fas fa-trash"></i></button>
                                            </form>
                                        </td>
                                    </tr>
                                </c:forEach>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>

                <div class="col-md-4">
                    <div class="card">
                        <div class="card-body">
                            <h5 class="fw-bold mb-3">Sipariş Özeti</h5>
                            <div class="d-flex justify-content-between mb-2">
                                <span>Toplam:</span>
                                <span class="fw-bold text-primary fs-5">
                                    <fmt:formatNumber value="${total}" type="number" minFractionDigits="2" maxFractionDigits="2"/> ₺
                                </span>
                            </div>
                            <hr>
                            <c:choose>
                                <c:when test="${not empty sessionScope.user}">
                                    <form action="${pageContext.request.contextPath}/siparis" method="post">
                                        <button type="submit" class="btn btn-success w-100 py-2">
                                            <i class="fas fa-check me-2"></i>Siparişi Tamamla
                                        </button>
                                    </form>
                                </c:when>
                                <c:otherwise>
                                    <a href="${pageContext.request.contextPath}/giris" class="btn btn-primary w-100 py-2">
                                        <i class="fas fa-sign-in-alt me-2"></i>Sipariş için Giriş Yap
                                    </a>
                                </c:otherwise>
                            </c:choose>
                            <a href="${pageContext.request.contextPath}/" class="btn btn-outline-secondary w-100 mt-2">
                                <i class="fas fa-arrow-left me-2"></i>Alışverişe Devam Et
                            </a>
                        </div>
                    </div>
                </div>
            </div>
        </c:otherwise>
    </c:choose>
</div>

<footer class="bg-dark text-white text-center py-4 mt-5">
    <p class="mb-0">© 2024 AcayKitap - Tüm hakları saklıdır.</p>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>