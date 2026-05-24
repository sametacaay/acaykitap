<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="tr">
<head>
    <meta charset="UTF-8">
    <title>AcayKitap - Sipariş Yönetimi</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
    <style>
        body { background-color: #f0f2f5; }
        .sidebar { background: linear-gradient(135deg, #1a1a2e, #16213e); min-height: 100vh; width: 250px; position: fixed; top: 0; left: 0; padding-top: 20px; }
        .sidebar .brand { color: #e94560; font-size: 1.4rem; font-weight: bold; padding: 15px 20px; border-bottom: 1px solid rgba(255,255,255,0.1); }
        .sidebar .nav-link { color: rgba(255,255,255,0.7); padding: 12px 20px; transition: all 0.3s; }
        .sidebar .nav-link:hover, .sidebar .nav-link.active { color: white; background: rgba(255,255,255,0.1); border-left: 3px solid #e94560; }
        .main-content { margin-left: 250px; padding: 30px; }
        .topbar { background: white; padding: 15px 30px; margin: -30px -30px 30px -30px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); display: flex; justify-content: space-between; align-items: center; }
    </style>
</head>
<body>

<div class="sidebar">
    <div class="brand"><i class="fas fa-book-open me-2"></i>AcayKitap</div>
    <nav class="nav flex-column mt-3">
        <a class="nav-link" href="${pageContext.request.contextPath}/admin/panel"><i class="fas fa-tachometer-alt me-2"></i>Panel</a>
        <a class="nav-link" href="${pageContext.request.contextPath}/admin/urunler"><i class="fas fa-book me-2"></i>Ürünler</a>
        <a class="nav-link" href="${pageContext.request.contextPath}/admin/kategoriler"><i class="fas fa-tags me-2"></i>Kategoriler</a>
        <a class="nav-link active" href="${pageContext.request.contextPath}/admin/siparisler"><i class="fas fa-shopping-bag me-2"></i>Siparişler</a>
        <a class="nav-link" href="${pageContext.request.contextPath}/admin/kullanicilar"><i class="fas fa-users me-2"></i>Kullanıcılar</a>
        <hr style="border-color: rgba(255,255,255,0.1);">
        <a class="nav-link" href="${pageContext.request.contextPath}/cikis"><i class="fas fa-sign-out-alt me-2"></i>Çıkış</a>
    </nav>
</div>

<div class="main-content">
    <div class="topbar">
        <h4 class="mb-0 fw-bold"><i class="fas fa-shopping-bag me-2"></i>Sipariş Yönetimi</h4>
    </div>

    <div class="card border-0 shadow-sm">
        <div class="card-body">
            <table class="table table-hover align-middle">
                <thead class="table-light">
                <tr>
                    <th>Sipariş No</th>
                    <th>Müşteri</th>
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
                        <td>${order.customerName}</td>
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
                            <a href="${pageContext.request.contextPath}/admin/siparisler?id=${order.id}" class="btn btn-outline-primary btn-sm">
                                <i class="fas fa-eye me-1"></i>Detay
                            </a>
                        </td>
                    </tr>
                </c:forEach>
                </tbody>
            </table>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>