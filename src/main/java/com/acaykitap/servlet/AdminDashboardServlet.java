package com.acaykitap.servlet;

import com.acaykitap.dao.CategoryDAO;
import com.acaykitap.dao.OrderDAO;
import com.acaykitap.dao.ProductDAO;
import com.acaykitap.dao.UserDAO;
import com.acaykitap.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

public class AdminDashboardServlet extends HttpServlet {

    private ProductDAO productDAO = new ProductDAO();
    private CategoryDAO categoryDAO = new CategoryDAO();
    private OrderDAO orderDAO = new OrderDAO();
    private UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        if (user == null || !"admin".equals(user.getRole())) {
            response.sendRedirect(request.getContextPath() + "/admin/giris");
            return;
        }

        request.setAttribute("totalProducts", productDAO.getTotalCount());
        request.setAttribute("totalCategories", categoryDAO.getAllCategories().size());
        request.setAttribute("totalOrders", orderDAO.getTotalCount());
        request.setAttribute("totalUsers", userDAO.getAllUsers().size());
        request.setAttribute("pendingOrders", orderDAO.getPendingCount());

        request.getRequestDispatcher("/admin/dashboard.jsp").forward(request, response);
    }
}