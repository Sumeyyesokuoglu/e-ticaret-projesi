package com.ecommerce.model;

import java.io.Serializable;
import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.List;

public class Cart implements Serializable {
    private static final long serialVersionUID = 1L;
    
    private final List<CartItem> items;

    public Cart() {
        this.items = new ArrayList<>();
    }

    public List<CartItem> getItems() {
        return items;
    }

    public boolean addItem(Product product, int quantity) {
        // Find if already exists
        for (CartItem item : items) {
            if (item.getProduct().getId() == product.getId()) {
                int newQty = item.getQuantity() + quantity;
                if (newQty > product.getStock()) {
                    return false; // exceeds stock
                }
                item.setQuantity(newQty);
                return true;
            }
        }
        
        // Add new
        if (quantity > product.getStock()) {
            return false; // exceeds stock
        }
        items.add(new CartItem(product, quantity));
        return true;
    }

    public boolean updateQuantity(int productId, int quantity) {
        if (quantity <= 0) {
            return removeItem(productId);
        }
        for (CartItem item : items) {
            if (item.getProduct().getId() == productId) {
                if (quantity > item.getProduct().getStock()) {
                    return false; // exceeds stock
                }
                item.setQuantity(quantity);
                return true;
            }
        }
        return false;
    }

    public boolean removeItem(int productId) {
        return items.removeIf(item -> item.getProduct().getId() == productId);
    }

    public BigDecimal getTotalPrice() {
        BigDecimal total = BigDecimal.ZERO;
        for (CartItem item : items) {
            total = total.add(item.getSubtotal());
        }
        return total;
    }

    public int getItemCount() {
        int count = 0;
        for (CartItem item : items) {
            count += item.getQuantity();
        }
        return count;
    }

    public void clear() {
        items.clear();
    }
}
