package com.example.__LeThanhTai.Repository;


import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;

import com.example.__LeThanhTai.Entity.Product;

public interface ProductRepository extends JpaRepository<Product, Integer> {
   
    Page<Product> findByCategoryUrl(String categoryUrl, Pageable pageable);
    
    Page<Product> findByCategoryUrlAndNameContainingIgnoreCase(String categoryUrl, String name, Pageable pageable);

    @org.springframework.data.jpa.repository.Query("SELECT p FROM Product p WHERE p.categoryUrl = :categoryUrl AND LOWER(p.name) LIKE LOWER(CONCAT('%', :name, '%')) AND LOWER(p.name) NOT LIKE LOWER(CONCAT('%', :excludeName, '%'))")
    Page<Product> findByCategoryUrlAndNameContainingExclude(
        @org.springframework.data.repository.query.Param("categoryUrl") String categoryUrl,
        @org.springframework.data.repository.query.Param("name") String name,
        @org.springframework.data.repository.query.Param("excludeName") String excludeName,
        Pageable pageable
    );

    Page<Product> findByNameContainingIgnoreCase(String name, Pageable pageable);

    //List<Product> findByCategoryUrl(String category_url);
}
