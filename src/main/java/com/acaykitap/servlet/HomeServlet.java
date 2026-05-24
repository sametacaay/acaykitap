package com.acaykitap.servlet;

import com.acaykitap.dao.CategoryDAO;
import com.acaykitap.dao.ProductDAO;
import com.acaykitap.model.Category;
import com.acaykitap.model.Product;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.List;

public class HomeServlet extends HttpServlet {

    private ProductDAO productDAO = new ProductDAO();
    private CategoryDAO categoryDAO = new CategoryDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {



        String categoryParam = request.getParameter("kategori");

        List<Product> products;
        List<Category> categories = categoryDAO.getActiveCategories();



        if (categoryParam != null && !categoryParam.isEmpty()) {
            try {
                int categoryId = Integer.parseInt(categoryParam);
                products = productDAO.getProductsByCategory(categoryId);
                request.setAttribute("selectedCategory", categoryId);
            } catch (NumberFormatException e) {
                products = productDAO.getAllActiveProducts();
            }
        } else {
            products = productDAO.getAllActiveProducts();
        }



        request.setAttribute("products", products);
        request.setAttribute("categories", categories);
        request.getRequestDispatcher("/index.jsp").forward(request, response);
    }
}