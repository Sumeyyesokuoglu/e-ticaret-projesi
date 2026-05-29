package com.ecommerce.controller;

import com.ecommerce.dao.UserDAO;
import com.ecommerce.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(name = "RegisterServlet", urlPatterns = {"/register"})
public class RegisterServlet extends HttpServlet {
    private final UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("/register.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String fullName = request.getParameter("fullName");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String phone = request.getParameter("phone");
        String address = request.getParameter("address");

        // Server-side validation
        if (fullName == null || fullName.trim().isEmpty() ||
            email == null || email.trim().isEmpty() ||
            password == null || password.isEmpty() ||
            phone == null || phone.trim().isEmpty() ||
            address == null || address.trim().isEmpty()) {
            
            request.setAttribute("errorMessage", "Tüm alanları doldurmak zorunludur.");
            request.getRequestDispatcher("/register.jsp").forward(request, response);
            return;
        }

        if (password.length() < 6) {
            request.setAttribute("errorMessage", "Şifre en az 6 karakter uzunluğunda olmalıdır.");
            request.getRequestDispatcher("/register.jsp").forward(request, response);
            return;
        }

        // Email duplicate check
        if (userDAO.isEmailExists(email.trim())) {
            request.setAttribute("errorMessage", "Bu e-posta adresi sistemde zaten kayıtlı.");
            request.getRequestDispatcher("/register.jsp").forward(request, response);
            return;
        }

        // Create user object
        User user = new User();
        user.setFullName(fullName.trim());
        user.setEmail(email.trim());
        user.setPassword(password);
        user.setPhone(phone.trim());
        user.setAddress(address.trim());
        user.setRole("customer");

        boolean success = userDAO.register(user);

        if (success) {
            request.getSession().setAttribute("successMessage", "Kayıt işleminiz başarıyla tamamlandı. Şimdi giriş yapabilirsiniz.");
            response.sendRedirect(request.getContextPath() + "/login");
        } else {
            request.setAttribute("errorMessage", "Kayıt sırasında bir hata oluştu. Lütfen daha sonra tekrar deneyin.");
            request.getRequestDispatcher("/register.jsp").forward(request, response);
        }
    }
}
