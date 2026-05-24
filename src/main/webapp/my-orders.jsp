<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="tr">
<head>
    <meta charset="UTF-8">
    <title>AcayKitap - Siparişlerim</title>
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
                <li class="nav-item"><a class="nav-link active" href="${pageContext.request.contextPath}/siparislerim"><i class="fas fa-box me-1"></i>Siparişlerim</a></li>
                <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/sepet"><i class="fas fa-shopping-cart me-1"></i>Sepet</a></li>
                <li class="nav-item"><span class="nav-link text-white">Merhaba, ${sessionScope.user.fullName}</span></li>
                <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/cikis">Çıkış</a></li>
            </ul>
        </div>
    </div>
</nav>

<div class="container mt-5">
    <h2 class="fw-bold mb-4"><i class="fas fa-box me-2"></i>Siparişlerim</h2>

    <c:choose>
        <c:when test="${empty orders}">
            <div class="text-center py-5">
                <i class="fas fa-box-open" style="font-size: 5rem; color: #dee2e6;"></i>
                <h4 class="text-muted mt-3">Henüz siparişiniz bulunmuyor.</h4>
                <a href="${pageContext.request.contextPath}/home" class="btn btn-primary mt-3">
                    <i class="fas fa-shopping-bag me-2"></i>Alışverişe Başla
                </a>
            </div>
        </c:when>
        <c:otherwise>
            <div class="card">
                <div class="card-body">
                    <table class="table table-hover align-middle">
                        <thead class="table-light">
                        <tr>
                            <th>Sipariş No</th>
                            <th>Tarih</th>
                            <th>Toplam</th>
                            <th>Durum</th>
                            <th>Detay</th>
                        </tr>
                        </thead>
                        <tbody>
                        <c:forEach var="order" items="${orders}">
                            <tr>
                                <td><strong>#${order.id}</strong></td>
                                <td><fmt:formatDate value="${order.orderDate}" pattern="dd.MM.yyyy HH:mm"/></td>
                                <td class="fw-bold text-primary">
                                    <fmt:formatNumber value="${order.totalAmount}" type="number" minFractionDigits="2" maxFractionDigits="2"/> ₺
                                </td>
                                <td>
                                    <c:choose>
                                        <c:when test="${order.status == 'Beklemede'}">
                                            <span class="badge bg-warning text-dark">${order.status}</span>
                                        </c:when>
                                        <c:when test="${order.status == 'Hazırlanıyor'}">
                                            <span class="badge bg-info">${order.status}</span>
                                        </c:when>
                                        <c:when test="${order.status == 'Kargoya Verildi'}">
                                            <span class="badge bg-primary">${order.status}</span>
                                        </c:when>
                                        <c:when test="${order.status == 'Tamamlandı'}">
                                            <span class="badge bg-success">${order.status}</span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="badge bg-danger">${order.status}</span>
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                                <td>
                                    <a href="${pageContext.request.contextPath}/siparislerim?id=${order.id}" class="btn btn-outline-primary btn-sm">
                                        <i class="fas fa-eye me-1"></i>Detay
                                    </a>
                                </td>
                            </tr>
                        </c:forEach>
                        </tbody>
                    </table>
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