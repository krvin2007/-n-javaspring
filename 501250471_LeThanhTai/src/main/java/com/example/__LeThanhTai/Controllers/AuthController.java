package com.example.__LeThanhTai.Controllers;

import org.springframework.security.core.Authentication;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;

import com.example.__LeThanhTai.DTO.LoginRequest;
import com.example.__LeThanhTai.DTO.RegisterRequest;
import com.example.__LeThanhTai.Entity.Customer;
import com.example.__LeThanhTai.Repository.CustomerRepository;
import lombok.RequiredArgsConstructor;
import java.time.LocalDateTime;

@Controller
@RequiredArgsConstructor
public class AuthController {

    private final CustomerRepository customerRepository;

    private final BCryptPasswordEncoder encoder;


    @GetMapping("/dang-nhap")//Giao diện đăng nhập
    //sử dụng thư viện security
    public String login(Model model) {
        Authentication authentication = SecurityContextHolder.getContext().getAuthentication();
        if (authentication == null || "anonymousUser".equals(authentication.getPrincipal())) {
            model.addAttribute("loginRequest", new LoginRequest());
            return "pages/auth/login";
        }
        return "redirect:/";

        //xử lý đăng nhập trong file CustomUserDetailService

    }

    @GetMapping("/dang-ky")//Giao diện đăng ký
    public String register(Model model) {
        //th:object="${RegisterRequest} == RegisterRequest
        model.addAttribute("registerRequest", new RegisterRequest());
        return "pages/auth/register";
    }

    @PostMapping("/dang-ky")
    //sau khi nhấn nút đăng ký
    //dữ liệu đăng ký sẽ lưu vào biến registerRequest
    public String register(Model model,@ModelAttribute("registerRequest") RegisterRequest registerRequest) {
        //isPresent = true  đã tồn tại username/email
        //isPresent = false chưa tồn tại username/email
        if (customerRepository.findByEmail(registerRequest.getUsername()).isPresent()) {
            //Thông báo lỗi
            model.addAttribute("error", "Email đăng ký đã tồn tại");
            return "pages/auth/register";
        }
        else{
            //đăng ký thành công
            Customer customer = new Customer();
            customer.setEmail(registerRequest.getUsername());
            customer.setPasswordHash(encoder.encode(registerRequest.getPasswordHash()));
            customer.setFullName(registerRequest.getFullName());
            customer.setCreatedAt(LocalDateTime.now());
            customerRepository.save(customer);
            return "redirect:/dang-nhap";//đăng ký thành công thì chuyển về trang đăng nhập
        }
    }
}
