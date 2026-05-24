<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="tr">
<head>
    <meta charset="UTF-8">
    <title>AcayKitap - Kayıt Ol</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
    <style>
        body { background: linear-gradient(135deg, #2c3e50, #3498db); min-height: 100vh; display: flex; align-items: center; padding: 30px 0; }
        .card { border: none; border-radius: 15px; box-shadow: 0 10px 30px rgba(0,0,0,0.2); }
        .brand { font-size: 2rem; font-weight: bold; color: #3498db; }
    </style>
</head>
<body>
<div class="container">
    <div class="row justify-content-center">
        <div class="col-md-6">
            <div class="card p-4">
                <div class="text-center mb-4">
                    <div class="brand"><i class="fas fa-book-open me-2"></i>AcayKitap</div>
                    <p class="text-muted">Yeni hesap oluşturun</p>
                </div>

                <c:if test="${not empty error}">
                    <div class="alert alert-danger">${error}</div>
                </c:if>

                <form action="${pageContext.request.contextPath}/kayit" method="post">
                    <div class="mb-3">
                        <label class="form-label">Ad Soyad *</label>
                        <input type="text" name="fullName" class="form-control" required placeholder="Adınız Soyadınız">
                    </div>
                    <div class="mb-3">
                        <label class="form-label">E-posta *</label>
                        <input type="email" name="email" class="form-control" required placeholder="ornek@mail.com">
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Şifre *</label>
                        <input type="password" name="password" class="form-control" required placeholder="Şifreniz">
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Telefon</label>
                        <input type="text" name="phone" class="form-control" placeholder="05XX XXX XX XX">
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Adres</label>
                        <textarea name="address" class="form-control" rows="3" placeholder="Teslimat adresiniz"></textarea>
                    </div>
                    <button type="submit" class="btn btn-primary w-100 py-2">
                        <i class="fas fa-user-plus me-2"></i>Kayıt Ol
                    </button>
                </form>

                <hr>
                <div class="text-center">
                    <p class="mb-1">Zaten hesabınız var mı? <a href="${pageContext.request.contextPath}/giris">Giriş Yap</a></p>
                    <a href="${pageContext.request.contextPath}/home" class="text-muted small">Ana Sayfaya Dön</a>
                </div>
            </div>
        </div>
    </div>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>