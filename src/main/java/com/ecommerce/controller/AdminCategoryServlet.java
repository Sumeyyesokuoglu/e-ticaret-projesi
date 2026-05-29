package com.ecommerce.controller;

import com.ecommerce.dao.CategoryDAO;
import com.ecommerce.model.Category;
import com.ecommerce.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet(name = "AdminCategoryServlet", urlPatterns = {"/admin/categories"})
public class AdminCategoryServlet extends HttpServlet {
    private final CategoryDAO categoryDAO = new CategoryDAO();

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

        if ("new".equalsIgnoreCase(action)) {
            request.getRequestDispatcher("/admin/category-form.jsp").forward(request, response);
        } else if ("edit".equalsIgnoreCase(action)) {
            try {
                int id = Integer.parseInt(request.getParameter("id"));
                Category category = categoryDAO.getCategoryById(id);
                if (category != null) {
                    request.setAttribute("category", category);
                    request.getRequestDispatcher("/admin/category-form.jsp").forward(request, response);
                } else {
                    request.getSession().setAttribute("errorMessage", "Düzenlenmek istenen kategori bulunamadı.");
                    response.sendRedirect(request.getContextPath() + "/admin/categories");
                }
            } catch (NumberFormatException e) {
                response.sendRedirect(request.getContextPath() + "/admin/categories");
            }
        } else {
            // Sadece aktif kategorileri listele
            List<Category> categories = categoryDAO.getActiveCategories();
            request.setAttribute("categories", categories);
            
            // Pass messages from session if redirect occurred
            if (request.getSession().getAttribute("successMessage") != null) {
                request.setAttribute("successMessage", request.getSession().getAttribute("successMessage"));
                request.getSession().removeAttribute("successMessage");
            }
            if (request.getSession().getAttribute("errorMessage") != null) {
                request.setAttribute("errorMessage", request.getSession().getAttribute("errorMessage"));
                request.getSession().removeAttribute("errorMessage");
            }
            
            request.getRequestDispatcher("/admin/categories.jsp").forward(request, response);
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

        if ("create".equalsIgnoreCase(action)) {
            createCategory(request, response);
        } else if ("update".equalsIgnoreCase(action)) {
            updateCategory(request, response);
        } else if ("delete".equalsIgnoreCase(action)) {
            deleteCategory(request, response);
        } else {
            response.sendRedirect(request.getContextPath() + "/admin/categories");
        }
    }

    private void createCategory(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String name = request.getParameter("name");
        String description = request.getParameter("description");
        boolean isActive = "true".equals(request.getParameter("isActive"));

        // Server-side validation
        if (name == null || name.trim().isEmpty()) {
            request.setAttribute("errorMessage", "Kategori adı alanı boş bırakılamaz.");
            request.getRequestDispatcher("/admin/category-form.jsp").forward(request, response);
            return;
        }

        Category category = new Category();
        category.setName(name.trim());
        category.setDescription(description != null ? description.trim() : "");
        category.setActive(isActive);

        boolean success = categoryDAO.addCategory(category);
        if (success) {
            request.getSession().setAttribute("successMessage", "Kategori başarıyla eklendi.");
        } else {
            request.getSession().setAttribute("errorMessage", "Kategori eklenirken hata oluştu.");
        }
        response.sendRedirect(request.getContextPath() + "/admin/categories");
    }

    private void updateCategory(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        try {
            int id = Integer.parseInt(request.getParameter("id"));
            String name = request.getParameter("name");
            String description = request.getParameter("description");
            boolean isActive = "true".equals(request.getParameter("isActive"));

            // Server-side validation
            if (name == null || name.trim().isEmpty()) {
                request.setAttribute("errorMessage", "Kategori adı alanı boş bırakılamaz.");
                request.setAttribute("category", categoryDAO.getCategoryById(id));
                request.getRequestDispatcher("/admin/category-form.jsp").forward(request, response);
                return;
            }

            Category category = new Category();
            category.setId(id);
            category.setName(name.trim());
            category.setDescription(description != null ? description.trim() : "");
            category.setActive(isActive);

            boolean success = categoryDAO.updateCategory(category);
            if (success) {
                request.getSession().setAttribute("successMessage", "Kategori başarıyla güncellendi.");
            } else {
                request.getSession().setAttribute("errorMessage", "Kategori güncellenirken hata oluştu.");
            }
        } catch (NumberFormatException e) {
            request.getSession().setAttribute("errorMessage", "Geçersiz kategori ID.");
        }
        response.sendRedirect(request.getContextPath() + "/admin/categories");
    }

    private void deleteCategory(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        
        try {
            int id = Integer.parseInt(request.getParameter("id"));
            boolean hasProducts = categoryDAO.hasProducts(id);
            
            boolean success = categoryDAO.deleteOrDeactivate(id);
            if (success) {
                if (hasProducts) {
                    request.getSession().setAttribute("successMessage", "Kategoriye bağlı ürünler bulunduğu için kategori tamamen silinmedi, pasif duruma getirildi.");
                } else {
                    request.getSession().setAttribute("successMessage", "Kategori başarıyla silindi.");
                }
            } else {
                request.getSession().setAttribute("errorMessage", "Kategori silinemedi.");
            }
        } catch (NumberFormatException e) {
            request.getSession().setAttribute("errorMessage", "Geçersiz kategori ID.");
        }
        response.sendRedirect(request.getContextPath() + "/admin/categories");
    }
}
