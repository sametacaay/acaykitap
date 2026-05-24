<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="tr">
<head>
    <meta charset="UTF-8">
    <title>AcayKitap - Ürün Formu</title>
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
        <a class="nav-link active" href="${pageContext.request.contextPath}/admin/urunler"><i class="fas fa-book me-2"></i>Ürünler</a>
        <a class="nav-link" href="${pageContext.request.contextPath}/admin/kategoriler"><i class="fas fa-tags me-2"></i>Kategoriler</a>
        <a class="nav-link" href="${pageContext.request.contextPath}/admin/siparisler"><i class="fas fa-shopping-bag me-2"></i>Siparişler</a>
        <a class="nav-link" href="${pageContext.request.contextPath}/admin/kullanicilar"><i class="fas fa-users me-2"></i>Kullanıcılar</a>
        <hr style="border-color: rgba(255,255,255,0.1);">
        <a class="nav-link" href="${pageContext.request.contextPath}/cikis"><i class="fas fa-sign-out-alt me-2"></i>Çıkış</a>
    </nav>
</div>

<div class="main-content">
    <div class="topbar">
        <h4 class="mb-0 fw-bold">
            <c:choose>
                <c:when test="${not empty product}">Ürün Düzenle</c:when>
                <c:otherwise>Yeni Ürün Ekle</c:otherwise>
            </c:choose>
        </h4>
        <a href="${pageContext.request.contextPath}/admin/urunler" class="btn btn-outline-secondary">
            <i class="fas fa-arrow-left me-2"></i>Geri
        </a>
    </div>

    <div class="card border-0 shadow-sm">
        <div class="card-body p-4">
            <c:if test="${not empty error}">
                <div class="alert alert-danger">${error}</div>
            </c:if>

            <form action="${pageContext.request.contextPath}/admin/urunler" method="post">
                <input type="hidden" name="action" value="${not empty product ? 'guncelle' : 'ekle'}">
                <c:if test="${not empty product}">
                    <input type="hidden" name="id" value="${product.id}">
                </c:if>

                <div class="row">
                    <div class="col-md-6 mb-3">
                        <label class="form-label fw-semibold">Ürün Adı *</label>
                        <input type="text" name="name" class="form-control" required
                               value="${not empty product ? product.name : ''}">
                    </div>
                    <div class="col-md-6 mb-3">
                        <label class="form-label fw-semibold">Kategori *</label>
                        <select name="categoryId" class="form-select" required>
                            <option value="">Kategori Seçin</option>
                            <c:forEach var="category" items="${categories}">
                                <option value="${category.id}"
                                    ${not empty product && product.categoryId == category.id ? 'selected' : ''}>
                                        ${category.name}
                                </option>
                            </c:forEach>
                        </select>
                    </div>
                    <div class="col-md-12 mb-3">
                        <label class="form-label fw-semibold">Açıklama</label>
                        <textarea name="description" class="form-control" rows="3">${not empty product ? product.description : ''}</textarea>
                    </div>
                    <div class="col-md-4 mb-3">
                        <label class="form-label fw-semibold">Fiyat (₺) *</label>
                        <input type="number" name="price" class="form-control" step="0.01" min="0.01" required
                               value="${not empty product ? product.price : ''}">
                    </div>
                    <div class="col-md-4 mb-3">
                        <label class="form-label fw-semibold">Stok Miktarı *</label>
                        <input type="number" name="stock" class="form-control" min="0" required
                               value="${not empty product ? product.stock : '0'}">
                    </div>
                    <div class="col-md-4 mb-3">
                        <label class="form-label fw-semibold">Görsel URL</label>
                        <input type="text" name="imageUrl" class="form-control"
                               value="${not empty product ? product.imageUrl : ''}">
                    </div>
                    <div class="col-md-12 mb-3">
                        <div class="form-check">
                            <input type="checkbox" name="isActive" class="form-check-input" id="isActive"
                            ${empty product || product.active ? 'checked' : ''}>
                            <label class="form-check-label" for="isActive">Aktif</label>
                        </div>
                    </div>
                </div>

                <button type="submit" class="btn btn-primary px-4">
                    <i class="fas fa-save me-2"></i>
                    <c:choose>
                        <c:when test="${not empty product}">Güncelle</c:when>
                        <c:otherwise>Kaydet</c:otherwise>
                    </c:choose>
                </button>
            </form>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>