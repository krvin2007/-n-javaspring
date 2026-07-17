package com.example.__LeThanhTai.Repository;


import org.springframework.data.jpa.repository.JpaRepository;

import com.example.__LeThanhTai.Entity.Employee;

import java.util.Optional;

public interface EmployeeRepository extends JpaRepository<Employee, Integer> {
    Optional<Employee> findByUsername(String username);
}
