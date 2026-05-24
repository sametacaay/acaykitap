<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="tr">
<head>
    <meta charset="UTF-8">
    <title>AcayKitap - Sipariş Detayı</title>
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
            <ul class="navbar-nav ms-auto">
                <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/siparislerim"><i class="fas fa-box me-1"></i>Siparişlerim</a></li>
                <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/cikis">Çıkış</a></li>
            </ul>
        </div>
    </div>
</nav>

<div class="container mt-5">
    <nav aria-label="breadcrumb" class="mb-4">
        <ol class="breadcrumb">
            <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/home">Ana Sayfa</a></li>
            <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/siparislerim">Siparişlerim</a></li>
            <li class="breadcrumb-item active">Sipariş #${order.id}</li>
        </ol>
    </nav>

    <div class="row">
        <div class="col-md-8">
            <div class="card mb-4">
                <div class="card-header bg-white">
                    <h5 class="mb-0"><i class="fas fa-list me-2"></i>Sipariş Ürünleri</h5>
                </div>
                <div class="card-body">
                    <table class="table align-middle">
                        <thead class="table-light">
                        <tr>
                            <th>Kitap</th>
                            <th>Birim Fiyat</th>
                            <th>Adet</th>
                            <th>Ara Toplam</th>
                        </tr>
                        </thead>
                        <tbody>
                        <c:forEach var="item" items="${order.orderItems}">
                            <tr>
                                <td>
                                    <div class="d-flex align-items-center gap-2">
                                        <i class="fas fa-book text-primary"></i>
                                            ${item.productName}
                                    </div>
                                </td>
                                <td><fmt:formatNumber value="${item.unitPrice}" type="number" minFractionDigits="2" maxFractionDigits="2"/> ₺</td>
                                <td>${item.quantity}</td>
                                <td class="fw-bold"><fmt:formatNumber value="${item.subtotal}" type="number" minFractionDigits="2" maxFractionDigits="2"/> ₺</td>
                            </tr>
                        </c:forEach>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>

        <div class="col-md-4">
            <div class="card">
                <div class="card-header bg-white">
                    <h5 class="mb-0"><i class="fas fa-info-circle me-2"></i>Sipariş Bilgileri</h5>
                </div>
                <div class="card-body">
                    <p><strong>Sipariş No:</strong> #${order.id}</p>
                    <p><strong>Tarih:</strong> <fmt:formatDate value="${order.orderDate}" pattern="dd.MM.yyyy HH:mm"/></p>
                    <p><strong>Durum:</strong>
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
                    </p>
                    <hr>
                    <div class="d-flex justify-content-between">
                        <strong>Toplam:</strong>
                        <strong class="text-primary fs-5">
                            <fmt:formatNumber value="${order.totalAmount}" type="number" minFractionDigits="2" maxFractionDigits="2"/> ₺
                        </strong>
                    </div>
                </div>
            </div>
            <a href="${pageContext.request.contextPath}/siparislerim" class="btn btn-outline-secondary w-100 mt-3">
                <i class="fas fa-arrow-left me-2"></i>Siparişlerime Dön
            </a>
        </div>
    </div>
</div>

<footer class="bg-dark text-white text-center py-4 mt-5">
    <p class="mb-0">© 2024 AcayKitap - Tüm hakları saklıdır.</p>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>