package com.acaykitap.servlet;

import com.acaykitap.dao.OrderDAO;
import com.acaykitap.dao.ProductDAO;
import com.acaykitap.model.CartItem;
import com.acaykitap.model.Order;
import com.acaykitap.model.OrderItem;
import com.acaykitap.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.math.BigDecimal;
import java.util.List;

public class OrderServlet extends HttpServlet {

    private OrderDAO orderDAO = new OrderDAO();
    private ProductDAO productDAO = new ProductDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/giris");
            return;
        }

        List<CartItem> cart = (List<CartItem>) session.getAttribute("cart");

        if (cart == null || cart.isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/sepet");
            return;
        }

        BigDecimal total = cart.stream()
                .map(CartItem::getSubtotal)
                .reduce(BigDecimal.ZERO, BigDecimal::add);

        Order order = new Order();
        order.setUserId(user.getId());
        order.setTotalAmount(total);

        int orderId = orderDAO.createOrder(order);

        if (orderId > 0) {
            for (CartItem cartItem : cart) {
                OrderItem item = new OrderItem();
                item.setOrderId(orderId);
                item.setProductId(cartItem.getProductId());
                item.setQuantity(cartItem.getQuantity());
                item.setUnitPrice(cartItem.getUnitPrice());
                item.setSubtotal(cartItem.getSubtotal());
                orderDAO.addOrderItem(item);

                // Stok güncelle
                com.acaykitap.model.Product product = productDAO.getById(cartItem.getProductId());
                if (product != null) {
                    product.setStock(product.getStock() - cartItem.getQuantity());
                    productDAO.update(product);
                }
            }

            session.removeAttribute("cart");
            request.setAttribute("success", "Siparişiniz başarıyla oluşturuldu!");
            request.setAttribute("orderId", orderId);
            request.getRequestDispatcher("/order-success.jsp").forward(request, response);
        } else {
            request.setAttribute("error", "Sipariş oluşturulurken hata oluştu!");
            response.sendRedirect(request.getContextPath() + "/sepet");
        }
    }
}