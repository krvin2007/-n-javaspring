package com.example.__LeThanhTai.Service;

import org.springframework.security.core.userdetails.User;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.security.core.userdetails.UserDetailsService;
import org.springframework.security.core.userdetails.UsernameNotFoundException;
import org.springframework.stereotype.Service;

import com.example.__LeThanhTai.Entity.Customer;
import com.example.__LeThanhTai.Repository.CustomerRepository;
import com.example.__LeThanhTai.Entity.Employee;
import com.example.__LeThanhTai.Repository.EmployeeRepository;

import lombok.RequiredArgsConstructor;
import java.util.Optional;

@Service
@RequiredArgsConstructor
public class CustomUserDetailsService implements UserDetailsService {

    private final CustomerRepository customerRepository;
    private final EmployeeRepository employeeRepository;
    
    //Hàm đăng nhập
    @Override
    public UserDetails loadUserByUsername(String email) throws UsernameNotFoundException {
        // 1. Thử tìm trong Customer (email đăng nhập)
        Optional<Customer> customerOpt = customerRepository.findByEmail(email);
        if (customerOpt.isPresent()) {
            Customer customer = customerOpt.get();
            return User.builder()
                    .username(customer.getEmail())
                    .password(customer.getPasswordHash()) // mật khẩu đã mã hóa
                    .roles("CUSTOMER")
                    .build();
        }

        // 2. Thử tìm trong Employee (username đăng nhập)
        Optional<Employee> employeeOpt = employeeRepository.findByUsername(email);
        if (employeeOpt.isPresent()) {
            Employee employee = employeeOpt.get();
            return User.builder()
                    .username(employee.getUsername())
                    .password(employee.getPasswordHash()) // mật khẩu đã mã hóa
                    .roles(employee.getRole().name()) // ADMIN, MANAGER, STAFF
                    .build();
        }

        throw new UsernameNotFoundException("Không tìm thấy tài khoản");
    }
}

