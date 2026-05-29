package com.ecommerce.controller;

import com.ecommerce.dao.UserDAO;
import com.ecommerce.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(name = "LoginServlet", urlPatterns = {"/login"})
public class LoginServlet extends HttpServlet {
    private final UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String action = request.getParameter("action");
        if ("logout".equalsIgnoreCase(action)) {
            // Remove user and admin attributes
            request.getSession().removeAttribute("user");
            request.getSession().removeAttribute("admin");
            // Optional: Invalidate session to clear cart, etc.
            // request.getSession().invalidate();
            request.getSession().setAttribute("successMessage", "Başarıyla çıkış yaptınız.");
            response.sendRedirect(request.getContextPath() + "/home");
            return;
        }

        request.getRequestDispatcher("/login.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        // Server-side validation
        if (email == null || email.trim().isEmpty() || password == null || password.isEmpty()) {
            request.setAttribute("errorMessage", "E-posta ve şifre alanları boş bırakılamaz.");
            request.getRequestDispatcher("/login.jsp").forward(request, response);
            return;
        }

        User user = userDAO.authenticate(email.trim(), password);

        if (user != null) {
            if (user.isAdmin()) {
                request.getSession().setAttribute("admin", user);
                response.sendRedirect(request.getContextPath() + "/admin/orders?action=dashboard");
            } else {
                request.getSession().setAttribute("user", user);
                // Redirect to referrer if checkout was intended
                String errorMessage = (String) request.getSession().getAttribute("errorMessage");
                if (errorMessage != null && errorMessage.contains("Siparişi tamamlamak")) {
                    request.getSession().removeAttribute("errorMessage");
                    response.sendRedirect(request.getContextPath() + "/cart");
                } else {
                    response.sendRedirect(request.getContextPath() + "/home");
                }
            }
        } else {
            request.setAttribute("errorMessage", "Hatalı e-posta veya şifre.");
            request.getRequestDispatcher("/login.jsp").forward(request, response);
        }
    }
}
