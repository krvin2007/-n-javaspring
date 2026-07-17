package com.example.__LeThanhTai.Controllers;

import java.util.List;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;

import com.example.__LeThanhTai.Entity.Product;
import com.example.__LeThanhTai.Service.ProductService;

import lombok.RequiredArgsConstructor;

@Controller
@RequiredArgsConstructor
public class ProductController {
    private final ProductService productService;

    // /danh-muc/dien-thoai, /danh-muc/laptop, ...
    @GetMapping("/danh-muc/{slug}")
    public String index(Model model, @PathVariable String slug,
            @org.springframework.web.bind.annotation.RequestParam(defaultValue = "1") int page,
            @org.springframework.web.bind.annotation.RequestParam(required = false) String search,
            @org.springframework.web.bind.annotation.RequestParam(required = false) String sort) {
        int pageSize = 10;
        int pageIndex = page - 1;
        if (pageIndex < 0) pageIndex = 0;

        org.springframework.data.domain.Page<Product> productPage = 
            productService.getProductByCategoryPage(slug, pageSize, pageIndex, search, sort);

        model.addAttribute("products", productPage.getContent());
        model.addAttribute("currentPage", page);
        model.addAttribute("totalPages", productPage.getTotalPages());
        model.addAttribute("slug", slug);
        model.addAttribute("search", search);
        model.addAttribute("sort", sort);
        return "pages/product/shop";
    }
    
    ///ao-thun/bo-the-thao-puma
    ///ao-thun/2
    /// slug = ao-thun
    /// id = 2
    @GetMapping("/danh-muc/{slug}/{id:[^.]+}") // slug === quan-jean
    //[^.]+ id không chứa dấu chấm
    public String detail(Model model, @PathVariable String slug, 
        @PathVariable Integer id) {
        //
        Product product = productService.findById(id);
        model.addAttribute("product", product);
        model.addAttribute("slug", slug);
        return "pages/product/single";
    }

    @GetMapping("/search")
    public String search(Model model, 
            @org.springframework.web.bind.annotation.RequestParam(required = false) String q,
            @org.springframework.web.bind.annotation.RequestParam(required = false) String search,
            @org.springframework.web.bind.annotation.RequestParam(defaultValue = "1") int page,
            @org.springframework.web.bind.annotation.RequestParam(required = false) String sort) {
        int pageSize = 10;
        int pageIndex = page - 1;
        if (pageIndex < 0) pageIndex = 0;

        String query = q != null ? q : search;
        if (query == null) query = "";

        org.springframework.data.domain.Page<Product> productPage = 
            productService.searchProducts(query, pageSize, pageIndex, sort);

        model.addAttribute("products", productPage.getContent());
        model.addAttribute("currentPage", page);
        model.addAttribute("totalPages", productPage.getTotalPages());
        model.addAttribute("slug", "search");
        model.addAttribute("search", query);
        model.addAttribute("sort", sort);
        return "pages/product/shop";
    }

    @GetMapping("/api/products/search-suggestions")
    @org.springframework.web.bind.annotation.ResponseBody
    public List<Product> searchSuggestions(@org.springframework.web.bind.annotation.RequestParam String q) {
        if (q == null || q.trim().isEmpty()) {
            return java.util.Collections.emptyList();
        }
        return productService.getSearchSuggestions(q.trim(), 5);
    }
}

