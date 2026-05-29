package com.ecommerce.controller;

import com.ecommerce.dao.ProductDAO;
import com.ecommerce.model.Cart;
import com.ecommerce.model.Product;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(name = "CartServlet", urlPatterns = {"/cart"})
public class CartServlet extends HttpServlet {
    private final ProductDAO productDAO = new ProductDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        // Ensure Cart exists in session
        getOrCreateCart(request);
        
        request.getRequestDispatcher("/cart.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String action = request.getParameter("action");
        Cart cart = getOrCreateCart(request);

        if ("add".equalsIgnoreCase(action)) {
            addToCart(request, response, cart);
        } else if ("update".equalsIgnoreCase(action)) {
            updateCart(request, response, cart);
        } else if ("remove".equalsIgnoreCase(action)) {
            removeFromCart(request, response, cart);
        } else if ("clear".equalsIgnoreCase(action)) {
            cart.clear();
            request.getSession().setAttribute("successMessage", "Sepet başarıyla temizlendi.");
            response.sendRedirect(request.getContextPath() + "/cart");
        } else {
            response.sendRedirect(request.getContextPath() + "/cart");
        }
    }

    private Cart getOrCreateCart(HttpServletRequest request) {
        Cart cart = (Cart) request.getSession().getAttribute("cart");
        if (cart == null) {
            cart = new Cart();
            request.getSession().setAttribute("cart", cart);
        }
        return cart;
    }

    private void addToCart(HttpServletRequest request, HttpServletResponse response, Cart cart)
            throws IOException {
        
        try {
            int productId = Integer.parseInt(request.getParameter("productId"));
            String qtyParam = request.getParameter("quantity");
            int quantity = 1;
            if (qtyParam != null && !qtyParam.trim().isEmpty()) {
                quantity = Integer.parseInt(qtyParam.trim());
            }

            Product product = productDAO.getProductById(productId);
            if (product != null && product.isActive()) {
                boolean success = cart.addItem(product, quantity);
                if (success) {
                    request.getSession().setAttribute("successMessage", product.getName() + " sepete eklendi.");
                } else {
                    request.getSession().setAttribute("errorMessage", "Yetersiz stok! Sepete eklemek istediğiniz miktar ürün stoğunu aşmaktadır.");
                }
            } else {
                request.getSession().setAttribute("errorMessage", "Eklenmek istenen ürün aktif değil veya bulunamadı.");
            }
        } catch (NumberFormatException e) {
            request.getSession().setAttribute("errorMessage", "Geçersiz sepet işlemi.");
        }
        
        // Redirect back to referring page or cart
        String referer = request.getHeader("referer");
        if (referer != null && !referer.isEmpty()) {
            response.sendRedirect(referer);
        } else {
            response.sendRedirect(request.getContextPath() + "/cart");
        }
    }

    private void updateCart(HttpServletRequest request, HttpServletResponse response, Cart cart)
            throws IOException {
        
        try {
            int productId = Integer.parseInt(request.getParameter("productId"));
            int quantity = Integer.parseInt(request.getParameter("quantity"));

            boolean success = cart.updateQuantity(productId, quantity);
            if (success) {
                request.getSession().setAttribute("successMessage", "Sepet güncellendi.");
            } else {
                request.getSession().setAttribute("errorMessage", "Yetersiz stok! Güncellenmek istenen miktar ürün stoğunu aşmaktadır.");
            }
        } catch (NumberFormatException e) {
            request.getSession().setAttribute("errorMessage", "Geçersiz adet formatı.");
        }
        response.sendRedirect(request.getContextPath() + "/cart");
    }

    private void removeFromCart(HttpServletRequest request, HttpServletResponse response, Cart cart)
            throws IOException {
        
        try {
            int productId = Integer.parseInt(request.getParameter("productId"));
            cart.removeItem(productId);
            request.getSession().setAttribute("successMessage", "Ürün sepetten çıkarıldı.");
        } catch (NumberFormatException e) {
            request.getSession().setAttribute("errorMessage", "Geçersiz sepet işlemi.");
        }
        response.sendRedirect(request.getContextPath() + "/cart");
    }
}
