package com.ecommerce.controller;

import com.ecommerce.dao.UserDAO;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(name = "AdminDashboardServlet", urlPatterns = {"/admin/dashboard"})
public class AdminDashboardServlet extends HttpServlet {
    private final UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Güvenlik Kontrolü: Admin değilse geri fırlat
        if (request.getSession().getAttribute("admin") == null) {
            response.sendRedirect(request.getContextPath() + "/admin/login");
            return;
        }

        // İster 6.2 verilerini çekip request'e gömüyoruz
        request.setAttribute("userCount", userDAO.getUserCount());
        request.setAttribute("categoryCount", userDAO.getCategoryCount());
        request.setAttribute("productCount", userDAO.getProductCount());
        request.setAttribute("orderCount", userDAO.getOrderCount());
        request.setAttribute("pendingOrderCount", userDAO.getPendingOrderCount());

        request.getRequestDispatcher("/admin/dashboard.jsp").forward(request, response);
    }
}