package com.example.__LeThanhTai.Controllers;

import java.util.List;

import org.springframework.security.core.Authentication;
import org.springframework.web.bind.annotation.ControllerAdvice;
import org.springframework.web.bind.annotation.ModelAttribute;

import com.example.__LeThanhTai.Entity.Cart;
import com.example.__LeThanhTai.Entity.Category;
import com.example.__LeThanhTai.Service.CartService;
import com.example.__LeThanhTai.Service.CategoryService;
import com.example.__LeThanhTai.Service.CustomerService;

import lombok.RequiredArgsConstructor;

@ControllerAdvice
@RequiredArgsConstructor
public class GlobalController {
    
    private final CategoryService categoriesService;
    private final CartService cartService;
    private final CustomerService customerService;

    @ModelAttribute("categories")
    public List<Category> getMenus(){
        return categoriesService.findAll();
    }

    @ModelAttribute("cartCount")
    public int getCartCount(Authentication authentication) {
        if (authentication == null || !authentication.isAuthenticated()
                || "anonymousUser".equals(authentication.getPrincipal())) {
            return 0;
        }
        try {
            Integer customerId = customerService.findByEmail(authentication.getName())
                    .orElseThrow(() -> new RuntimeException("Không tìm thấy khách hàng"))
                    .getId();
            Cart cart = cartService.getCart(customerId);
            return cart.getTotalQuantity() != null ? cart.getTotalQuantity() : 0;
        } catch (Exception e) {
            return 0;
        }
    }
}

