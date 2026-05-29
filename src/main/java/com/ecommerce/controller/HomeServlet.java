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

@WebServlet(name = "HomeServlet", urlPatterns = {"/home"})
public class HomeServlet extends HttpServlet {
    private final ProductDAO productDAO = new ProductDAO();
    private final CategoryDAO categoryDAO = new CategoryDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int page = 1;
        int limit = 12;
        String pageParam = request.getParameter("page");
        if (pageParam != null) {
            try { page = Integer.parseInt(pageParam); } catch (Exception e) {}
        }
        int offset = (page - 1) * limit;

        String query = request.getParameter("query");
        String categoryParam = request.getParameter("category");
        
        List<Product> products;
        int totalProducts = 0;
        List<Category> categories = categoryDAO.getActiveCategories();

        if ("true".equals(request.getParameter("showFavorites"))) {
            products = productDAO.getActiveProducts(); // get all
            java.util.Set<Integer> favs = (java.util.Set<Integer>) request.getSession().getAttribute("favorites");
            if (favs != null && !favs.isEmpty()) {
                products = products.stream().filter(p -> favs.contains(p.getId())).collect(java.util.stream.Collectors.toList());
            } else {
                products = new java.util.ArrayList<>();
            }
            totalProducts = products.size();
            int toIndex = Math.min(offset + limit, products.size());
            if (offset < products.size()) {
                products = products.subList(offset, toIndex);
            } else {
                products = new java.util.ArrayList<>();
            }
            request.setAttribute("showingFavorites", true);
        } else if (query != null && !query.trim().isEmpty()) {
            products = productDAO.searchProducts(query.trim(), limit, offset);
            totalProducts = productDAO.getSearchProductCount(query.trim());
            request.setAttribute("searchQuery", query); 
        } else if (categoryParam != null && !categoryParam.trim().isEmpty()) {
            try {
                int categoryId = Integer.parseInt(categoryParam.trim());
                products = productDAO.getProductsByCategory(categoryId, limit, offset);
                totalProducts = productDAO.getProductCountByCategory(categoryId);
            } catch (NumberFormatException e) {
                products = productDAO.getActiveProducts(limit, offset);
                totalProducts = productDAO.getActiveProductCount();
            }
        } else {
            products = productDAO.getActiveProducts(limit, offset);
            totalProducts = productDAO.getActiveProductCount();
        }

        int totalPages = (int) Math.ceil((double) totalProducts / limit);
        request.setAttribute("currentPage", page);
        request.setAttribute("totalPages", totalPages);

        request.setAttribute("products", products);
        request.setAttribute("categories", categories);

        // 4. index.jsp sayfasına yönlendirerek verileri ekrana dök
        request.getRequestDispatcher("/index.jsp").forward(request, response);
    }
}