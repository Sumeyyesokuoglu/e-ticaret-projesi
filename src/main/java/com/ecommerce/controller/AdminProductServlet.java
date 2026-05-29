package com.ecommerce.controller;

import com.ecommerce.dao.CategoryDAO;
import com.ecommerce.dao.ProductDAO;
import com.ecommerce.model.Category;
import com.ecommerce.model.Product;
import com.ecommerce.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;
import java.io.File;
import java.io.IOException;
import java.math.BigDecimal;
import java.nio.file.Paths;
import java.util.List;
import java.util.UUID;

@WebServlet(name = "AdminProductServlet", urlPatterns = {"/admin/products"})
@MultipartConfig(fileSizeThreshold = 1024 * 1024 * 2, maxFileSize = 1024 * 1024 * 10, maxRequestSize = 1024 * 1024 * 50)
public class AdminProductServlet extends HttpServlet {
    private final ProductDAO productDAO = new ProductDAO();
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
        List<Category> categories = categoryDAO.getAllCategories();
        request.setAttribute("categories", categories);

        if ("new".equalsIgnoreCase(action)) {
            request.getRequestDispatcher("/admin/product-form.jsp").forward(request, response);
        } else if ("edit".equalsIgnoreCase(action)) {
            try {
                int id = Integer.parseInt(request.getParameter("id"));
                Product product = productDAO.getProductById(id);
                if (product != null) {
                    request.setAttribute("product", product);
                    request.getRequestDispatcher("/admin/product-form.jsp").forward(request, response);
                } else {
                    request.getSession().setAttribute("errorMessage", "Düzenlenmek istenen ürün bulunamadı.");
                    response.sendRedirect(request.getContextPath() + "/admin/products");
                }
            } catch (NumberFormatException e) {
                response.sendRedirect(request.getContextPath() + "/admin/products");
            }
        } else {
            // Sadece aktif ürünleri listele
            List<Product> products = productDAO.getActiveProducts();
            request.setAttribute("products", products);
            
            // Pass messages from session if redirect occurred
            if (request.getSession().getAttribute("successMessage") != null) {
                request.setAttribute("successMessage", request.getSession().getAttribute("successMessage"));
                request.getSession().removeAttribute("successMessage");
            }
            if (request.getSession().getAttribute("errorMessage") != null) {
                request.setAttribute("errorMessage", request.getSession().getAttribute("errorMessage"));
                request.getSession().removeAttribute("errorMessage");
            }
            
            request.getRequestDispatcher("/admin/products.jsp").forward(request, response);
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
            createProduct(request, response);
        } else if ("update".equalsIgnoreCase(action)) {
            updateProduct(request, response);
        } else if ("delete".equalsIgnoreCase(action)) {
            deleteProduct(request, response);
        } else {
            response.sendRedirect(request.getContextPath() + "/admin/products");
        }
    }

    private void createProduct(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String name = request.getParameter("name");
        String categoryIdStr = request.getParameter("categoryId");
        String priceStr = request.getParameter("price");
        String stockStr = request.getParameter("stock");
        String imageUrl = request.getParameter("imageUrl");
        try {
            Part filePart = request.getPart("imageFile");
            if (filePart != null && filePart.getSize() > 0) {
                String originalName = Paths.get(filePart.getSubmittedFileName()).getFileName().toString();
                if (originalName.length() > 50) {
                    originalName = originalName.substring(originalName.length() - 50);
                }
                String fileName = UUID.randomUUID().toString() + "-" + originalName;
                String uploadPath = request.getServletContext().getRealPath("") + File.separator + "uploads";
                File uploadDir = new File(uploadPath);
                if (!uploadDir.exists()) uploadDir.mkdirs(); // Fix: use mkdirs() instead of mkdir()
                filePart.write(uploadPath + File.separator + fileName);
                imageUrl = request.getContextPath() + "/uploads/" + fileName;
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        String description = request.getParameter("description");
        boolean isActive = "true".equals(request.getParameter("isActive"));

        // Server-side validation
        if (name == null || name.trim().isEmpty() ||
            categoryIdStr == null || categoryIdStr.trim().isEmpty() ||
            priceStr == null || priceStr.trim().isEmpty() ||
            stockStr == null || stockStr.trim().isEmpty()) {
            
            request.setAttribute("errorMessage", "Yıldızlı (*) alanları doldurmak zorunludur.");
            request.setAttribute("categories", categoryDAO.getAllCategories());
            request.getRequestDispatcher("/admin/product-form.jsp").forward(request, response);
            return;
        }

        try {
            int categoryId = Integer.parseInt(categoryIdStr);
            BigDecimal price = new BigDecimal(priceStr);
            int stock = Integer.parseInt(stockStr);

            if (price.compareTo(BigDecimal.ZERO) <= 0 || stock < 0) {
                request.setAttribute("errorMessage", "Fiyat 0'dan büyük, stok negatif olmamalıdır.");
                request.setAttribute("categories", categoryDAO.getAllCategories());
                request.getRequestDispatcher("/admin/product-form.jsp").forward(request, response);
                return;
            }

            if (imageUrl == null || imageUrl.trim().isEmpty()) {
                imageUrl = "https://images.unsplash.com/photo-1531403009284-440f080d1e12?w=500";
            }

            Product product = new Product();
            product.setCategoryId(categoryId);
            product.setName(name.trim());
            product.setDescription(description != null ? description.trim() : "");
            product.setPrice(price);
            product.setStock(stock);
            product.setImageUrl(imageUrl.trim());
            product.setActive(isActive);

            boolean success = productDAO.addProduct(product);
            if (success) {
                request.getSession().setAttribute("successMessage", "Ürün başarıyla eklendi.");
            } else {
                request.getSession().setAttribute("errorMessage", "Ürün eklenirken veritabanı hatası oluştu.");
            }
        } catch (NumberFormatException e) {
            request.getSession().setAttribute("errorMessage", "Fiyat veya stok miktarı geçersiz formatta.");
        }
        response.sendRedirect(request.getContextPath() + "/admin/products");
    }

    private void updateProduct(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        try {
            int id = Integer.parseInt(request.getParameter("id"));
            String name = request.getParameter("name");
            String categoryIdStr = request.getParameter("categoryId");
            String priceStr = request.getParameter("price");
            String stockStr = request.getParameter("stock");
            String imageUrl = request.getParameter("imageUrl");
            try {
                Part filePart = request.getPart("imageFile");
                if (filePart != null && filePart.getSize() > 0) {
                    String originalName = Paths.get(filePart.getSubmittedFileName()).getFileName().toString();
                    if (originalName.length() > 50) {
                        originalName = originalName.substring(originalName.length() - 50);
                    }
                    String fileName = UUID.randomUUID().toString() + "-" + originalName;
                    String uploadPath = request.getServletContext().getRealPath("") + File.separator + "uploads";
                    File uploadDir = new File(uploadPath);
                    if (!uploadDir.exists()) uploadDir.mkdirs();
                    filePart.write(uploadPath + File.separator + fileName);
                    imageUrl = request.getContextPath() + "/uploads/" + fileName;
                }
            } catch (Exception e) {
                e.printStackTrace();
            }
            String description = request.getParameter("description");
            boolean isActive = "true".equals(request.getParameter("isActive"));

            // Server-side validation
            if (name == null || name.trim().isEmpty() ||
                categoryIdStr == null || categoryIdStr.trim().isEmpty() ||
                priceStr == null || priceStr.trim().isEmpty() ||
                stockStr == null || stockStr.trim().isEmpty()) {
                
                request.setAttribute("errorMessage", "Yıldızlı (*) alanları doldurmak zorunludur.");
                request.setAttribute("categories", categoryDAO.getAllCategories());
                request.setAttribute("product", productDAO.getProductById(id));
                request.getRequestDispatcher("/admin/product-form.jsp").forward(request, response);
                return;
            }

            int categoryId = Integer.parseInt(categoryIdStr);
            BigDecimal price = new BigDecimal(priceStr);
            int stock = Integer.parseInt(stockStr);

            if (price.compareTo(BigDecimal.ZERO) <= 0 || stock < 0) {
                request.setAttribute("errorMessage", "Fiyat 0'dan büyük, stok negatif olmamalıdır.");
                request.setAttribute("categories", categoryDAO.getAllCategories());
                request.setAttribute("product", productDAO.getProductById(id));
                request.getRequestDispatcher("/admin/product-form.jsp").forward(request, response);
                return;
            }

            if (imageUrl == null || imageUrl.trim().isEmpty()) {
                imageUrl = "https://images.unsplash.com/photo-1531403009284-440f080d1e12?w=500";
            }

            Product product = new Product();
            product.setId(id);
            product.setCategoryId(categoryId);
            product.setName(name.trim());
            product.setDescription(description != null ? description.trim() : "");
            product.setPrice(price);
            product.setStock(stock);
            product.setImageUrl(imageUrl.trim());
            product.setActive(isActive);

            boolean success = productDAO.updateProduct(product);
            if (success) {
                request.getSession().setAttribute("successMessage", "Ürün başarıyla güncellendi.");
            } else {
                request.getSession().setAttribute("errorMessage", "Ürün güncellenirken hata oluştu.");
            }
        } catch (NumberFormatException e) {
            request.getSession().setAttribute("errorMessage", "Parametre hatası.");
        }
        response.sendRedirect(request.getContextPath() + "/admin/products");
    }

    private void deleteProduct(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        
        try {
            int id = Integer.parseInt(request.getParameter("id"));
            boolean success = productDAO.deleteProduct(id);
            if (success) {
                request.getSession().setAttribute("successMessage", "Ürün başarıyla silindi.");
            } else {
                request.getSession().setAttribute("errorMessage", "Ürün silinemedi.");
            }
        } catch (NumberFormatException e) {
            request.getSession().setAttribute("errorMessage", "Geçersiz ürün ID.");
        }
        response.sendRedirect(request.getContextPath() + "/admin/products");
    }
}
