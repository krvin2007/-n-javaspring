package com.example.__LeThanhTai.Repository;

import org.springframework.data.jpa.repository.JpaRepository;

import com.example.__LeThanhTai.Entity.Customer;

import java.util.Optional;

public interface CustomerRepository
        extends JpaRepository<Customer, Integer> {

    Optional<Customer> findByEmail(String email);
}
