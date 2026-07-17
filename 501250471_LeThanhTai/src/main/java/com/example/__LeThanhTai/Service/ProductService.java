package com.example.__LeThanhTai.Service;

import java.util.List;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;


import com.example.__LeThanhTai.Entity.Product;

import com.example.__LeThanhTai.Repository.ProductRepository;

import lombok.RequiredArgsConstructor;

@Service
@RequiredArgsConstructor
public class ProductService {
    //Tạo biến có kiểu dữ liệu repository
    private final ProductRepository productRepository;

    //Lấy sản phẩm theo trang có giới hạn số lượng
    public List<Product> takeProduct(int limit, int page) {
        Pageable pageable = PageRequest.of(page,limit);
        return productRepository.findAll(pageable).getContent();
    }

    public List<Product> getProductByCategory(String category_url, int limit, int page) {
        Pageable pageable = PageRequest.of(page,limit);
        return productRepository.findByCategoryUrl(category_url, pageable).getContent();
    }

    public Page<Product> getProductByCategoryPage(String category_url, int limit, int page, String search, String sort) {
        org.springframework.data.domain.Sort sortObj = org.springframework.data.domain.Sort.unsorted();
        if ("low-to-high".equals(sort)) {
            sortObj = org.springframework.data.domain.Sort.by("price").ascending();
        } else if ("high-to-low".equals(sort)) {
            sortObj = org.springframework.data.domain.Sort.by("price").descending();
        }

        Pageable pageable = PageRequest.of(page, limit, sortObj);

        if (search != null && !search.trim().isEmpty()) {
            if ("Chuột".equalsIgnoreCase(search.trim())) {
                return productRepository.findByCategoryUrlAndNameContainingExclude(category_url, "Chuột", "Lót chuột", pageable);
            }
            return productRepository.findByCategoryUrlAndNameContainingIgnoreCase(category_url, search.trim(), pageable);
        } else {
            return productRepository.findByCategoryUrl(category_url, pageable);
        }
    }

    public Product findById(Integer id) {
        return productRepository.findById(id).orElse(null);
    }

    public Page<Product> searchProducts(String name, int limit, int page, String sort) {
        org.springframework.data.domain.Sort sortObj = org.springframework.data.domain.Sort.unsorted();
        if ("low-to-high".equals(sort)) {
            sortObj = org.springframework.data.domain.Sort.by("price").ascending();
        } else if ("high-to-low".equals(sort)) {
            sortObj = org.springframework.data.domain.Sort.by("price").descending();
        }

        Pageable pageable = PageRequest.of(page, limit, sortObj);
        return productRepository.findByNameContainingIgnoreCase(name, pageable);
    }

    public List<Product> getSearchSuggestions(String query, int limit) {
        Pageable pageable = PageRequest.of(0, limit);
        return productRepository.findByNameContainingIgnoreCase(query, pageable).getContent();
    }
}
