package com.ecommerce.controller;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.HashSet;
import java.util.Set;

@WebServlet(name = "FavoriteServlet", urlPatterns = {"/favorite"})
public class FavoriteServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        PrintWriter out = response.getWriter();
        
        String productIdStr = request.getParameter("productId");
        if (productIdStr == null || productIdStr.trim().isEmpty()) {
            out.print("{\"status\":\"error\", \"message\":\"Product ID required\"}");
            return;
        }
        
        int productId;
        try {
            productId = Integer.parseInt(productIdStr);
        } catch (NumberFormatException e) {
            out.print("{\"status\":\"error\", \"message\":\"Invalid Product ID\"}");
            return;
        }

        HttpSession session = request.getSession(true);
        if (session.getAttribute("user") == null && session.getAttribute("admin") == null) {
            out.print("{\"status\":\"unauthorized\"}");
            return;
        }

        Set<Integer> favorites = (Set<Integer>) session.getAttribute("favorites");
        if (favorites == null) {
            favorites = new HashSet<>();
        }

        boolean isFavorite;
        if (favorites.contains(productId)) {
            favorites.remove(productId);
            isFavorite = false;
        } else {
            favorites.add(productId);
            isFavorite = true;
        }

        session.setAttribute("favorites", favorites);

        out.print("{\"status\":\"success\", \"isFavorite\":" + isFavorite + "}");
        out.flush();
    }
}
