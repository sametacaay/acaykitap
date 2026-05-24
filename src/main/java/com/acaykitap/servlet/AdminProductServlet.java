package com.acaykitap.servlet;

import com.acaykitap.dao.CategoryDAO;
import com.acaykitap.dao.ProductDAO;
import com.acaykitap.model.Product;
import com.acaykitap.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.math.BigDecimal;
import java.util.List;

public class AdminProductServlet extends HttpServlet {

    private ProductDAO productDAO = new ProductDAO();
    private CategoryDAO categoryDAO = new CategoryDAO();

    private boolean isAdmin(HttpServletRequest request) {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        return user != null && "admin".equals(user.getRole());
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        if (!isAdmin(request)) {
            response.sendRedirect(request.getContextPath() + "/admin/giris");
            return;
        }

        String action = request.getParameter("action");

        if ("ekle".equals(action) || "duzenle".equals(action)) {
            if ("duzenle".equals(action)) {
                int id = Integer.parseInt(request.getParameter("id"));
                request.setAttribute("product", productDAO.getById(id));
            }
            request.setAttribute("categories", categoryDAO.getAllCategories());
            request.getRequestDispatcher("/admin/product-form.jsp").forward(request, response);

        } else if ("sil".equals(action)) {
            int id = Integer.parseInt(request.getParameter("id"));
            productDAO.delete(id);
            response.sendRedirect(request.getContextPath() + "/admin/urunler");

        } else {
            request.setAttribute("products", productDAO.getAllProducts());
            request.getRequestDispatcher("/admin/products.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        if (!isAdmin(request)) {
            response.sendRedirect(request.getContextPath() + "/admin/giris");
            return;
        }

        request.setCharacterEncoding("UTF-8");
        String action = request.getParameter("action");

        String name = request.getParameter("name");
        String description = request.getParameter("description");
        String priceStr = request.getParameter("price");
        String stockStr = request.getParameter("stock");
        String imageUrl = request.getParameter("imageUrl");
        int categoryId = Integer.parseInt(request.getParameter("categoryId"));
        boolean isActive = request.getParameter("isActive") != null;

        if (name == null || name.isEmpty() || priceStr == null || priceStr.isEmpty()) {
            request.setAttribute("error", "Ürün adı ve fiyat zorunludur!");
            request.setAttribute("categories", categoryDAO.getAllCategories());
            request.getRequestDispatcher("/admin/product-form.jsp").forward(request, response);
            return;
        }

        BigDecimal price = new BigDecimal(priceStr);
        int stock = Integer.parseInt(stockStr);

        if (price.compareTo(BigDecimal.ZERO) <= 0) {
            request.setAttribute("error", "Fiyat 0'dan büyük olmalıdır!");
            request.setAttribute("categories", categoryDAO.getAllCategories());
            request.getRequestDispatcher("/admin/product-form.jsp").forward(request, response);
            return;
        }

        if (stock < 0) {
            request.setAttribute("error", "Stok miktarı negatif olamaz!");
            request.setAttribute("categories", categoryDAO.getAllCategories());
            request.getRequestDispatcher("/admin/product-form.jsp").forward(request, response);
            return;
        }

        Product product = new Product();
        product.setName(name);
        product.setDescription(description);
        product.setPrice(price);
        product.setStock(stock);
        product.setImageUrl(imageUrl);
        product.setCategoryId(categoryId);
        product.setActive(isActive);

        if ("guncelle".equals(action)) {
            int id = Integer.parseInt(request.getParameter("id"));
            product.setId(id);
            productDAO.update(product);
        } else {
            productDAO.add(product);
        }

        response.sendRedirect(request.getContextPath() + "/admin/urunler");
    }
}