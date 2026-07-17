package com.example.__LeThanhTai.Repository;

import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import com.example.__LeThanhTai.Entity.Cart;

@Repository
public interface CartRepository extends JpaRepository<Cart,Long>{
    Optional<Cart> findByCustomerId(Integer customerId);

    @Query("SELECT c FROM Cart c LEFT JOIN FETCH c.details WHERE c.customerId = :customerId")
    Optional<Cart> findByCustomerIdWithDetails(@Param("customerId") Integer customerId);
}
