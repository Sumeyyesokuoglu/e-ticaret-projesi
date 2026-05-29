package com.ecommerce.controller;

import com.ecommerce.dao.*;
import com.ecommerce.model.Order;
import com.ecommerce.model.OrderItem;
import com.ecommerce.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet(name = "AdminOrderServlet", urlPatterns = {"/admin/orders"})
public class AdminOrderServlet extends HttpServlet {
    private final OrderDAO orderDAO = new OrderDAO();
    private final ProductDAO productDAO = new ProductDAO();
    private final CategoryDAO categoryDAO = new CategoryDAO();
    private final UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        // Authorization check
        User admin = (User) request.getSession().getAttribute("admin");
        if (admin == null) {
            response.sendRedirect(request.getContextPath() + "/admin/login");
            return;
        }

        String action = request.getParameter("action");

        if ("dashboard".equalsIgnoreCase(action)) {
            showDashboard(request, response);
        } else if ("users".equalsIgnoreCase(action)) {
            showUsers(request, response);
        } else if ("detail".equalsIgnoreCase(action)) {
            showOrderDetail(request, response);
        } else {
            // Default: List all orders
            List<Order> orders = orderDAO.getAllOrders();
            request.setAttribute("orders", orders);
            
            // Pass messages from session if redirect occurred
            if (request.getSession().getAttribute("successMessage") != null) {
                request.setAttribute("successMessage", request.getSession().getAttribute("successMessage"));
                request.getSession().removeAttribute("successMessage");
            }
            
            request.getRequestDispatcher("/admin/orders.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        // Authorization check
        User admin = (User) request.getSession().getAttribute("admin");
        if (admin == null) {
            response.sendRedirect(request.getContextPath() + "/admin/login");
            return;
        }

        String action = request.getParameter("action");

        if ("updateStatus".equalsIgnoreCase(action)) {
            updateOrderStatus(request, response);
        } else {
            response.sendRedirect(request.getContextPath() + "/admin/orders");
        }
    }

    private void showDashboard(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        int productCount = productDAO.getProductCount();
        int categoryCount = categoryDAO.getCategoryCount();
        int userCount = userDAO.getUserCount();
        int orderCount = orderDAO.getOrderCount();
        int pendingOrderCount = orderDAO.getPendingOrderCount();

        request.setAttribute("productCount", productCount);
        request.setAttribute("categoryCount", categoryCount);
        request.setAttribute("userCount", userCount);
        request.setAttribute("orderCount", orderCount);
        request.setAttribute("pendingOrderCount", pendingOrderCount);

        request.getRequestDispatcher("/admin/dashboard.jsp").forward(request, response);
    }

    private void showUsers(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        List<User> users = userDAO.getAllUsers();
        request.setAttribute("users", users);
        request.getRequestDispatcher("/admin/users.jsp").forward(request, response);
    }

    private void showOrderDetail(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        try {
            int id = Integer.parseInt(request.getParameter("id"));
            Order order = orderDAO.getOrderById(id);
            if (order != null) {
                List<OrderItem> items = orderDAO.getOrderItems(id);
                request.setAttribute("order", order);
                request.setAttribute("orderItems", items);
                
                // Pass success messages from session
                if (request.getSession().getAttribute("successMessage") != null) {
                    request.setAttribute("successMessage", request.getSession().getAttribute("successMessage"));
                    request.getSession().removeAttribute("successMessage");
                }
                
                request.getRequestDispatcher("/admin/order-detail.jsp").forward(request, response);
            } else {
                request.getSession().setAttribute("errorMessage", "Sipariş bulunamadı.");
                response.sendRedirect(request.getContextPath() + "/admin/orders");
            }
        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/admin/orders");
        }
    }

    private void updateOrderStatus(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        
        try {
            int id = Integer.parseInt(request.getParameter("id"));
            String status = request.getParameter("status");

            boolean success = orderDAO.updateOrderStatus(id, status);
            if (success) {
                request.getSession().setAttribute("successMessage", "Sipariş durumu başarıyla güncellendi.");
            } else {
                request.getSession().setAttribute("errorMessage", "Sipariş durumu güncellenemedi.");
            }
            response.sendRedirect(request.getContextPath() + "/admin/orders?action=detail&id=" + id);
        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/admin/orders");
        }
    }
}
