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
public class HomeController {
    private final ProductService productService;
    private final com.example.__LeThanhTai.Service.CustomerService customerService;

    @GetMapping("/")//Trang chủ
    public String index(Model model){
        List<Product> products = productService.takeProduct(10, 0);
        model.addAttribute("isHome", true);
        model.addAttribute("products", products);
        return "pages/home/index";
    }

    @GetMapping("/xep-hang") // Trang xếp hạng khách hàng
    public String rankings(Model model) {
        List<java.util.Map<String, Object>> rankings = customerService.getCustomerRankings();
        model.addAttribute("rankings", rankings);
        model.addAttribute("top1", rankings.size() > 0 ? rankings.get(0) : null);
        model.addAttribute("top2", rankings.size() > 1 ? rankings.get(1) : null);
        model.addAttribute("top3", rankings.size() > 2 ? rankings.get(2) : null);
        model.addAttribute("isRankings", true);
        return "pages/home/rankings";
    }

    @GetMapping("/api/xep-hang/khach-hang/{id}/mua-gi") // API lấy danh sách mua hàng của khách hàng
    @org.springframework.web.bind.annotation.ResponseBody
    public List<java.util.Map<String, Object>> getCustomerPurchases(@PathVariable Integer id) {
        return customerService.getCustomerPurchases(id);
    }
}

