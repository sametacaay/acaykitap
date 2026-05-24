package com.acaykitap.servlet;

import com.acaykitap.dao.ProductDAO;
import com.acaykitap.model.CartItem;
import com.acaykitap.model.Product;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.List;

public class CartServlet extends HttpServlet {

    private ProductDAO productDAO = new ProductDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        List<CartItem> cart = getCart(session);

        BigDecimal total = cart.stream()
                .map(CartItem::getSubtotal)
                .reduce(BigDecimal.ZERO, BigDecimal::add);

        request.setAttribute("cart", cart);
        request.setAttribute("total", total);
        request.getRequestDispatcher("/cart.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        String action = request.getParameter("action");
        HttpSession session = request.getSession();
        List<CartItem> cart = getCart(session);

        if ("ekle".equals(action)) {
            int productId = Integer.parseInt(request.getParameter("productId"));
            int quantity = Integer.parseInt(request.getParameter("quantity") != null
                    ? request.getParameter("quantity") : "1");

            Product product = productDAO.getById(productId);
            if (product != null && product.getStock() > 0) {
                boolean found = false;
                for (CartItem item : cart) {
                    if (item.getProductId() == productId) {
                        int newQty = item.getQuantity() + quantity;
                        if (newQty > product.getStock()) newQty = product.getStock();
                        item.setQuantity(newQty);
                        found = true;
                        break;
                    }
                }
                if (!found) {
                    CartItem item = new CartItem(
                            product.getId(),
                            product.getName(),
                            product.getPrice(),
                            quantity,
                            product.getImageUrl()
                    );
                    cart.add(item);
                }
            }
            response.sendRedirect(request.getContextPath() + "/sepet");

        } else if ("cikar".equals(action)) {
            int productId = Integer.parseInt(request.getParameter("productId"));
            cart.removeIf(item -> item.getProductId() == productId);
            response.sendRedirect(request.getContextPath() + "/sepet");

        } else if ("guncelle".equals(action)) {
            int productId = Integer.parseInt(request.getParameter("productId"));
            int quantity = Integer.parseInt(request.getParameter("quantity"));
            Product product = productDAO.getById(productId);

            for (CartItem item : cart) {
                if (item.getProductId() == productId) {
                    if (quantity <= 0) {
                        cart.remove(item);
                    } else {
                        if (product != null && quantity > product.getStock()) {
                            quantity = product.getStock();
                        }
                        item.setQuantity(quantity);
                    }
                    break;
                }
            }
            response.sendRedirect(request.getContextPath() + "/sepet");
        }

        session.setAttribute("cart", cart);
    }

    @SuppressWarnings("unchecked")
    private List<CartItem> getCart(HttpSession session) {
        List<CartItem> cart = (List<CartItem>) session.getAttribute("cart");
        if (cart == null) {
            cart = new ArrayList<>();
            session.setAttribute("cart", cart);
        }
        return cart;
    }
}