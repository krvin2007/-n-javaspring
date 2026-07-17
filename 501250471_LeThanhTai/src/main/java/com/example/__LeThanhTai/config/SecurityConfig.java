package com.example.__LeThanhTai.config;

import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.security.config.annotation.web.builders.HttpSecurity;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.security.web.SecurityFilterChain;

import org.springframework.security.web.csrf.CsrfTokenRequestAttributeHandler;
import jakarta.servlet.http.HttpServletResponse;

@Configuration
public class SecurityConfig {

    // Mã hóa mật khẩu người dùng bằng thuật toán mã hóa mạnh BCrypt
    @Bean
    public BCryptPasswordEncoder encoder() {
        return new BCryptPasswordEncoder();
    }

    // Cấu hình bộ lọc bảo mật chính của Spring Security
    @Bean
    public SecurityFilterChain filterChain(HttpSecurity http) throws Exception {
        // Cấu hình trình xử lý CSRF Token để tự động gắn vào Request Attribute
        CsrfTokenRequestAttributeHandler requestHandler = new CsrfTokenRequestAttributeHandler();
        requestHandler.setCsrfRequestAttributeName(null);

        http
            // Kích hoạt tính năng bảo mật CSRF (chống giả mạo yêu cầu chéo trang)
            .csrf(csrf -> csrf
                .csrfTokenRequestHandler(requestHandler)
            )
            // Phân quyền truy cập các API và URL
            .authorizeHttpRequests(auth -> auth
                // Đường dẫn giỏ hàng bắt buộc phải đăng nhập mới truy cập được
                .requestMatchers("/gio-hang/**").authenticated()
                // Đường dẫn quản trị yêu cầu vai trò admin, manager hoặc staff
                .requestMatchers("/admin/**").hasAnyRole("ADMIN", "MANAGER", "STAFF")
                // Tất cả các đường dẫn khác cho phép truy cập công khai không cần đăng nhập
                .anyRequest().permitAll()
            )
            // Cấu hình xử lý lỗi khi người dùng chưa đăng nhập nhưng cố truy cập vùng bảo mật
            .exceptionHandling(ex -> ex.authenticationEntryPoint((request, response, authException) -> {
                // Nếu yêu cầu xuất phát từ các API, trả về JSON chứa mã lỗi 401
                if (request.getRequestURI().startsWith("/api/")) {
                    response.setStatus(HttpServletResponse.SC_UNAUTHORIZED);
                    response.setContentType("application/json;charset=UTF-8");
                    response.getWriter().write(
                        "{\"success\":false,\"message\":\"Vui lòng đăng nhập để thực hiện thao tác này\"}"
                    );
                } else {
                    // Nếu là các trang web thông thường, chuyển hướng sang trang đăng nhập
                    response.sendRedirect("/dang-nhap");
                }
            }))
            // Cấu hình Form đăng nhập tùy chỉnh của hệ thống
            .formLogin(form -> form
                .loginPage("/dang-nhap")             // Đường dẫn tới trang giao diện đăng nhập
                .loginProcessingUrl("/dang-nhap")    // API xử lý đăng nhập (do Spring Security tự động xử lý)
                .defaultSuccessUrl("/", true)        // Trang mặc định chuyển hướng tới sau khi đăng nhập thành công
                .failureUrl("/dang-nhap?error")      // URL chuyển hướng khi đăng nhập thất bại
                .permitAll()
            )
            // Cấu hình đăng xuất hệ thống
            .logout(logout -> logout
                .logoutUrl("/logout")                // API thực hiện đăng xuất
                .logoutSuccessUrl("/")               // Chuyển hướng về trang chủ sau khi đăng xuất thành công
                .permitAll()
            );
            
        return http.build();
    }
}

