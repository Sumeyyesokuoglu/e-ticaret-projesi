package com.ecommerce.controller;

import com.ecommerce.dao.CategoryDAO;
import com.ecommerce.dao.ProductDAO;
import com.ecommerce.model.Category;
import com.ecommerce.model.Product;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet(name = "ProductServlet", urlPatterns = {"/products"})
public class ProductServlet extends HttpServlet {
    private final ProductDAO productDAO = new ProductDAO();
    private final CategoryDAO categoryDAO = new CategoryDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String action = request.getParameter("action");
        
        if ("detail".equalsIgnoreCase(action)) {
            showProductDetail(request, response);
        } else {
            filterByCategory(request, response);
        }
    }

    private void showProductDetail(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        try {
            int id = Integer.parseInt(request.getParameter("id"));
            Product product = productDAO.getProductById(id);
            
            if (product != null && product.isActive()) {
                request.setAttribute("product", product);
                request.getRequestDispatcher("/product-detail.jsp").forward(request, response);
            } else {
                request.getSession().setAttribute("errorMessage", "Ürün bulunamadı veya satışta değil.");
                response.sendRedirect(request.getContextPath() + "/home");
            }
        } catch (NumberFormatException e) {
            request.getSession().setAttribute("errorMessage", "Geçersiz ürün kimliği.");
            response.sendRedirect(request.getContextPath() + "/home");
        }
    }

    private void filterByCategory(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        try {
            int categoryId = Integer.parseInt(request.getParameter("category"));
            Category category = categoryDAO.getCategoryById(categoryId);
            
            if (category != null && category.isActive()) {
                List<Product> products = productDAO.getProductsByCategory(categoryId);
                List<Category> categories = categoryDAO.getActiveCategories();
                
                request.setAttribute("products", products);
                request.setAttribute("categories", categories);
                request.setAttribute("selectedCategoryId", categoryId);
                request.setAttribute("selectedCategoryName", category.getName());
                
                request.getRequestDispatcher("/index.jsp").forward(request, response);
            } else {
                request.getSession().setAttribute("errorMessage", "Kategori bulunamadı veya aktif değil.");
                response.sendRedirect(request.getContextPath() + "/home");
            }
        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/home");
        }
    }
}
