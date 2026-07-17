package com.example.__LeThanhTai.Service;

import org.springframework.stereotype.Service;

import com.example.__LeThanhTai.Entity.Employee;
import com.example.__LeThanhTai.Repository.EmployeeRepository;

import lombok.RequiredArgsConstructor;

@Service
@RequiredArgsConstructor
public class EmployeeService {
    private final EmployeeRepository employeeRepository;

    public Employee findById(Integer id) {
        return employeeRepository.findById(id).orElse(null);
    }

    public Employee findByUsername(String username) {
        return employeeRepository.findByUsername(username).orElse(null);    
    }

}

