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
        <h4 class="mb-0 fw-bold">Sipariş #${order.id} Detayı</h4>
        <a href="${pageContext.request.contextPath}/admin/siparisler" class="btn btn-outline-secondary">
            <i class="fas fa-arrow-left me-2"></i>Geri
        </a>
    </div>

    <div class="row">
        <div class="col-md-8">
            <div class="card border-0 shadow-sm mb-4">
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
            <div class="card border-0 shadow-sm mb-3">
                <div class="card-header bg-white">
                    <h5 class="mb-0"><i class="fas fa-info-circle me-2"></i>Sipariş Bilgileri</h5>
                </div>
                <div class="card-body">
                    <p><strong>Sipariş No:</strong> #${order.id}</p>
                    <p><strong>Müşteri:</strong> ${order.customerName}</p>
                    <p><strong>Tarih:</strong> <fmt:formatDate value="${order.orderDate}" pattern="dd.MM.yyyy HH:mm"/></p>
                    <hr>
                    <div class="d-flex justify-content-between">
                        <strong>Toplam:</strong>
                        <strong class="text-primary fs-5">
                            <fmt:formatNumber value="${order.totalAmount}" type="number" minFractionDigits="2" maxFractionDigits="2"/> ₺
                        </strong>
                    </div>
                </div>
            </div>

            <div class="card border-0 shadow-sm">
                <div class="card-header bg-white">
                    <h5 class="mb-0"><i class="fas fa-edit me-2"></i>Durum Güncelle</h5>
                </div>
                <div class="card-body">
                    <form action="${pageContext.request.contextPath}/admin/siparisler" method="post">
                        <input type="hidden" name="orderId" value="${order.id}">
                        <div class="mb-3">
                            <select name="status" class="form-select">
                                <option value="Beklemede" ${order.status == 'Beklemede' ? 'selected' : ''}>Beklemede</option>
                                <option value="Hazırlanıyor" ${order.status == 'Hazırlanıyor' ? 'selected' : ''}>Hazırlanıyor</option>
                                <option value="Kargoya Verildi" ${order.status == 'Kargoya Verildi' ? 'selected' : ''}>Kargoya Verildi</option>
                                <option value="Tamamlandı" ${order.status == 'Tamamlandı' ? 'selected' : ''}>Tamamlandı</option>
                                <option value="İptal Edildi" ${order.status == 'İptal Edildi' ? 'selected' : ''}>İptal Edildi</option>
                            </select>
                        </div>
                        <button type="submit" class="btn btn-primary w-100">
                            <i class="fas fa-save me-2"></i>Güncelle
                        </button>
                    </form>
                </div>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>