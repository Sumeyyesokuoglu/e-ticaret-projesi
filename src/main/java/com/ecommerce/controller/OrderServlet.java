package com.ecommerce.controller;

import com.ecommerce.dao.OrderDAO;
import com.ecommerce.model.*;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

@WebServlet(name = "OrderServlet", urlPatterns = {"/orders"})
public class OrderServlet extends HttpServlet {
    private final OrderDAO orderDAO = new OrderDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        User user = (User) request.getSession().getAttribute("user");
        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        String action = request.getParameter("action");
        List<Order> orders = orderDAO.getOrdersByUser(user.getId());
        request.setAttribute("orders", orders);

        if ("detail".equalsIgnoreCase(action)) {
            try {
                int id = Integer.parseInt(request.getParameter("id"));
                Order order = orderDAO.getOrderById(id);
                
                // Security check: Verify order belongs to the logged-in user
                if (order != null && order.getUserId() == user.getId()) {
                    List<OrderItem> items = orderDAO.getOrderItems(id);
                    request.setAttribute("selectedOrder", order);
                    request.setAttribute("orderItems", items);
                } else {
                    request.setAttribute("errorMessage", "Sipariş bulunamadı veya yetkiniz yok.");
                }
            } catch (NumberFormatException e) {
                request.setAttribute("errorMessage", "Geçersiz sipariş ID.");
            }
        }

        request.getRequestDispatcher("/my-orders.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        User user = (User) request.getSession().getAttribute("user");
        if (user == null) {
            request.getSession().setAttribute("errorMessage", "Siparişi tamamlamak için lütfen önce giriş yapın.");
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        String action = request.getParameter("action");
        if ("checkout".equalsIgnoreCase(action)) {
            processCheckout(request, response, user);
        } else {
            response.sendRedirect(request.getContextPath() + "/orders");
        }
    }

    private void processCheckout(HttpServletRequest request, HttpServletResponse response, User user)
            throws IOException {
        
        Cart cart = (Cart) request.getSession().getAttribute("cart");
        if (cart == null || cart.getItems().isEmpty()) {
            request.getSession().setAttribute("errorMessage", "Sepetiniz boş olduğu için sipariş oluşturulamaz.");
            response.sendRedirect(request.getContextPath() + "/cart");
            return;
        }

        // Create Order Model
        Order order = new Order();
        order.setUserId(user.getId());
        order.setTotalAmount(cart.getTotalPrice());
        order.setStatus("Beklemede");

        // Map CartItems to OrderItems
        List<OrderItem> items = new ArrayList<>();
        for (CartItem cartItem : cart.getItems()) {
            OrderItem orderItem = new OrderItem();
            orderItem.setProductId(cartItem.getProduct().getId());
            orderItem.setQuantity(cartItem.getQuantity());
            orderItem.setUnitPrice(cartItem.getProduct().getPrice());
            orderItem.setSubtotal(cartItem.getSubtotal());
            items.add(orderItem);
        }

        // Save order via Transaction
        boolean success = orderDAO.createOrder(order, items);
        if (success) {
            // Clear cart from session
            cart.clear();
            request.getSession().setAttribute("successMessage", "Siparişiniz başarıyla oluşturuldu.");
            response.sendRedirect(request.getContextPath() + "/orders");
        } else {
            request.getSession().setAttribute("errorMessage", "Sipariş oluşturulurken bir hata oluştu. Lütfen ürün stoklarını kontrol edip tekrar deneyin.");
            response.sendRedirect(request.getContextPath() + "/cart");
        }
    }
}
