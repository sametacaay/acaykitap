<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="tr">
<head>
    <meta charset="UTF-8">
    <title>AcayKitap - Sipariş Başarılı</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
    <style>
        body { background-color: #f8f9fa; }
        .navbar { background: linear-gradient(135deg, #2c3e50, #3498db); }
        .navbar-brand { font-size: 1.8rem; font-weight: bold; color: white !important; }
        .success-icon { font-size: 6rem; color: #28a745; }
    </style>
</head>
<body>

<nav class="navbar navbar-expand-lg navbar-dark">
    <div class="container">
        <a class="navbar-brand" href="${pageContext.request.contextPath}/home"><i class="fas fa-book-open me-2"></i>AcayKitap</a>
    </div>
</nav>

<div class="container mt-5">
    <div class="row justify-content-center">
        <div class="col-md-6 text-center">
            <div class="card p-5 border-0 shadow">
                <div class="success-icon mb-4">
                    <i class="fas fa-check-circle"></i>
                </div>
                <h2 class="fw-bold text-success">Siparişiniz Alındı!</h2>
                <p class="text-muted fs-5">Siparişiniz başarıyla oluşturuldu.</p>
                <div class="alert alert-success">
                    <strong>Sipariş No: #${orderId}</strong>
                </div>
                <div class="d-flex gap-3 justify-content-center mt-3">
                    <a href="${pageContext.request.contextPath}/siparislerim" class="btn btn-primary">
                        <i class="fas fa-box me-2"></i>Siparişlerimi Gör
                    </a>
                    <a href="${pageContext.request.contextPath}/home" class="btn btn-outline-secondary">
                        <i class="fas fa-shopping-bag me-2"></i>Alışverişe Devam Et
                    </a>
                </div>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>