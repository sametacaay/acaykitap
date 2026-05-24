package com.acaykitap.servlet;

import com.acaykitap.dao.CategoryDAO;
import com.acaykitap.model.Category;
import com.acaykitap.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

public class AdminCategoryServlet extends HttpServlet {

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
                request.setAttribute("category", categoryDAO.getById(id));
            }
            request.getRequestDispatcher("/admin/category-form.jsp").forward(request, response);

        } else if ("sil".equals(action)) {
            int id = Integer.parseInt(request.getParameter("id"));
            if (categoryDAO.hasProducts(id)) {
                categoryDAO.delete(id);
                request.setAttribute("info", "Kategoriye ait ürünler olduğu için kategori pasif yapıldı.");
            } else {
                categoryDAO.delete(id);
            }
            response.sendRedirect(request.getContextPath() + "/admin/kategoriler");

        } else {
            request.setAttribute("categories", categoryDAO.getAllCategories());
            request.getRequestDispatcher("/admin/categories.jsp").forward(request, response);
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
        boolean isActive = request.getParameter("isActive") != null;

        if (name == null || name.isEmpty()) {
            request.setAttribute("error", "Kategori adı zorunludur!");
            request.getRequestDispatcher("/admin/category-form.jsp").forward(request, response);
            return;
        }

        Category category = new Category();
        category.setName(name);
        category.setDescription(description);
        category.setActive(isActive);

        if ("guncelle".equals(action)) {
            int id = Integer.parseInt(request.getParameter("id"));
            category.setId(id);
            categoryDAO.update(category);
        } else {
            categoryDAO.add(category);
        }

        response.sendRedirect(request.getContextPath() + "/admin/kategoriler");
    }
}