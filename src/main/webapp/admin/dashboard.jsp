<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="tr">
<head>
    <meta charset="UTF-8">
    <title>AcayKitap - Admin Panel</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
    <style>
        body { background-color: #f0f2f5; }
        .sidebar { background: linear-gradient(135deg, #1a1a2e, #16213e); min-height: 100vh; width: 250px; position: fixed; top: 0; left: 0; padding-top: 20px; }
        .sidebar .brand { color: #e94560; font-size: 1.4rem; font-weight: bold; padding: 15px 20px; border-bottom: 1px solid rgba(255,255,255,0.1); }
        .sidebar .nav-link { color: rgba(255,255,255,0.7); padding: 12px 20px; transition: all 0.3s; }
        .sidebar .nav-link:hover, .sidebar .nav-link.active { color: white; background: rgba(255,255,255,0.1); border-left: 3px solid #e94560; }
        .main-content { margin-left: 250px; padding: 30px; }
        .stat-card { border: none; border-radius: 15px; box-shadow: 0 2px 15px rgba(0,0,0,0.1); }
        .topbar { background: white; padding: 15px 30px; margin: -30px -30px 30px -30px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); display: flex; justify-content: space-between; align-items: center; }
    </style>
</head>
<body>

<!-- Sidebar -->
<div class="sidebar">
    <div class="brand"><i class="fas fa-book-open me-2"></i>AcayKitap</div>
    <nav class="nav flex-column mt-3">
        <a class="nav-link active" href="${pageContext.request.contextPath}/admin/panel"><i class="fas fa-tachometer-alt me-2"></i>Panel</a>
        <a class="nav-link" href="${pageContext.request.contextPath}/admin/urunler"><i class="fas fa-book me-2"></i>Ürünler</a>
        <a class="nav-link" href="${pageContext.request.contextPath}/admin/kategoriler"><i class="fas fa-tags me-2"></i>Kategoriler</a>
        <a class="nav-link" href="${pageContext.request.contextPath}/admin/siparisler"><i class="fas fa-shopping-bag me-2"></i>Siparişler</a>
        <a class="nav-link" href="${pageContext.request.contextPath}/admin/kullanicilar"><i class="fas fa-users me-2"></i>Kullanıcılar</a>
        <hr style="border-color: rgba(255,255,255,0.1);">
        <a class="nav-link" href="${pageContext.request.contextPath}/cikis"><i class="fas fa-sign-out-alt me-2"></i>Çıkış</a>
    </nav>
</div>

<!-- Main Content -->
<div class="main-content">
    <div class="topbar">
        <h4 class="mb-0 fw-bold">Dashboard</h4>
        <span class="text-muted">Hoş geldiniz, ${sessionScope.user.fullName}</span>
    </div>

    <div class="row g-4">
        <div class="col-md-3">
            <div class="card stat-card text-white" style="background: linear-gradient(135deg, #667eea, #764ba2);">
                <div class="card-body">
                    <div class="d-flex justify-content-between align-items-center">
                        <div>
                            <p class="mb-1 opacity-75">Toplam Ürün</p>
                            <h2 class="fw-bold mb-0">${totalProducts}</h2>
                        </div>
                        <i class="fas fa-book fa-2x opacity-75"></i>
                    </div>
                </div>
            </div>
        </div>
        <div class="col-md-3">
            <div class="card stat-card text-white" style="background: linear-gradient(135deg, #f093fb, #f5576c);">
                <div class="card-body">
                    <div class="d-flex justify-content-between align-items-center">
                        <div>
                            <p class="mb-1 opacity-75">Toplam Kategori</p>
                            <h2 class="fw-bold mb-0">${totalCategories}</h2>
                        </div>
                        <i class="fas fa-tags fa-2x opacity-75"></i>
                    </div>
                </div>
            </div>
        </div>
        <div class="col-md-3">
            <div class="card stat-card text-white" style="background: linear-gradient(135deg, #4facfe, #00f2fe);">
                <div class="card-body">
                    <div class="d-flex justify-content-between align-items-center">
                        <div>
                            <p class="mb-1 opacity-75">Toplam Sipariş</p>
                            <h2 class="fw-bold mb-0">${totalOrders}</h2>
                        </div>
                        <i class="fas fa-shopping-bag fa-2x opacity-75"></i>
                    </div>
                </div>
            </div>
        </div>
        <div class="col-md-3">
            <div class="card stat-card text-white" style="background: linear-gradient(135deg, #43e97b, #38f9d7);">
                <div class="card-body">
                    <div class="d-flex justify-content-between align-items-center">
                        <div>
                            <p class="mb-1 opacity-75">Toplam Kullanıcı</p>
                            <h2 class="fw-bold mb-0">${totalUsers}</h2>
                        </div>
                        <i class="fas fa-users fa-2x opacity-75"></i>
                    </div>
                </div>
            </div>
        </div>
        <div class="col-md-3">
            <div class="card stat-card text-white" style="background: linear-gradient(135deg, #fa709a, #fee140);">
                <div class="card-body">
                    <div class="d-flex justify-content-between align-items-center">
                        <div>
                            <p class="mb-1 opacity-75">Bekleyen Sipariş</p>
                            <h2 class="fw-bold mb-0">${pendingOrders}</h2>
                        </div>
                        <i class="fas fa-clock fa-2x opacity-75"></i>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <div class="row mt-4">
        <div class="col-12">
            <div class="card border-0 shadow-sm">
                <div class="card-body text-center py-5">
                    <i class="fas fa-chart-line fa-4x text-muted mb-3"></i>
                    <h5 class="text-muted">Hızlı Erişim</h5>
                    <div class="d-flex gap-3 justify-content-center mt-3">
                        <a href="${pageContext.request.contextPath}/admin/urunler?action=ekle" class="btn btn-primary"><i class="fas fa-plus me-2"></i>Yeni Ürün</a>
                        <a href="${pageContext.request.contextPath}/admin/kategoriler?action=ekle" class="btn btn-success"><i class="fas fa-plus me-2"></i>Yeni Kategori</a>
                        <a href="${pageContext.request.contextPath}/admin/siparisler" class="btn btn-warning"><i class="fas fa-eye me-2"></i>Siparişleri Gör</a>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>