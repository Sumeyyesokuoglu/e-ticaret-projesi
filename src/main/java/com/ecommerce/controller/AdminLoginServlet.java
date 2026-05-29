package com.ecommerce.controller;

import com.ecommerce.dao.UserDAO;
import com.ecommerce.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(name = "AdminLoginServlet", urlPatterns = {"/admin/login"})
public class AdminLoginServlet extends HttpServlet {
    private final UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        // If already logged in, redirect to dashboard
        if (request.getSession().getAttribute("admin") != null) {
            response.sendRedirect(request.getContextPath() + "/admin/dashboard");
            return;
        }
        
        request.getRequestDispatcher("/admin/login.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        if (email == null || email.trim().isEmpty() || password == null || password.isEmpty()) {
            request.setAttribute("errorMessage", "Tüm alanları doldurmak zorunludur.");
            request.getRequestDispatcher("/admin/login.jsp").forward(request, response);
            return;
        }

        User user = userDAO.authenticate(email.trim(), password);

        if (user != null && user.isAdmin()) {
            request.getSession().setAttribute("admin", user);
            
            // Admin Dashboard Servlet'ine yönlendir (verilerin yüklenmesi için)
            response.sendRedirect(request.getContextPath() + "/admin/dashboard");
            
        } else {
            if (user == null) {
                request.setAttribute("errorMessage", "Hatalı e-posta veya şifre. (Sistem veritabanında bu eşleşmeyi bulamadı, lütfen sayfayı yenileyip tekrar deneyin.)");
            } else {
                request.setAttribute("errorMessage", "Hatalı e-posta veya şifre, ya da yönetici yetkiniz bulunmuyor. (Rol: " + user.getRole() + ")");
            }
            request.getRequestDispatcher("/admin/login.jsp").forward(request, response);
        }
    }
}