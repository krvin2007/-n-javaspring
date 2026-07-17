package com.example.__LeThanhTai.Controllers;

import org.springframework.security.core.Authentication;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.example.__LeThanhTai.DTO.AddCartRequest;
import com.example.__LeThanhTai.DTO.UpdateCartRequest;
import com.example.__LeThanhTai.Entity.Cart;
import com.example.__LeThanhTai.Entity.Customer;
import com.example.__LeThanhTai.Service.CartService;
import com.example.__LeThanhTai.Service.CustomerService;
import com.example.__LeThanhTai.Service.OrderService;

import lombok.RequiredArgsConstructor;

@Controller
@RequestMapping("/gio-hang")
@RequiredArgsConstructor
public class CartPageController {

    private final CartService cartService;
    private final CustomerService customerService;
    private final OrderService orderService;

    // GET: /gio-hang - Hiển thị trang giỏ hàng của khách hàng
    @GetMapping
    public String viewCart(Model model, Authentication authentication) {
        Cart cart = cartService.getCart(getCustomerId(authentication));
        model.addAttribute("cart", cart);
        return "pages/home/cart";
    }

    // POST: /gio-hang/them - Thêm sản phẩm biến thể vào giỏ hàng
    @PostMapping("/them")
    public String addToCart(
            @RequestParam Integer variantId,
            @RequestParam(defaultValue = "1") Integer quantity,
            Authentication authentication,
            RedirectAttributes redirectAttributes) {

        try {
            AddCartRequest request = new AddCartRequest();
            request.setCustomerId(getCustomerId(authentication));
            request.setVariantId(variantId);
            request.setQuantity(quantity);

            cartService.addToCart(request);
            redirectAttributes.addFlashAttribute("message", "Đã thêm sản phẩm vào giỏ hàng");
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("error", e.getMessage());
        }
        return "redirect:/gio-hang";
    }

    // POST: /gio-hang/cap-nhat - Cập nhật số lượng sản phẩm biến thể trong giỏ hàng
    @PostMapping("/cap-nhat")
    public String updateQuantity(
            @RequestParam Integer variantId,
            @RequestParam Integer quantity,
            Authentication authentication,
            RedirectAttributes redirectAttributes) {

        try {
            UpdateCartRequest request = new UpdateCartRequest();
            request.setCustomerId(getCustomerId(authentication));
            request.setVariantId(variantId);
            request.setQuantity(quantity);

            cartService.updateQuantity(request);
            redirectAttributes.addFlashAttribute("message", "Đã cập nhật giỏ hàng");
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("error", e.getMessage());
        }
        return "redirect:/gio-hang";
    }

    // POST: /gio-hang/xoa - Xóa sản phẩm biến thể khỏi giỏ hàng
    @PostMapping("/xoa")
    public String removeItem(
            @RequestParam Integer variantId,
            Authentication authentication,
            RedirectAttributes redirectAttributes) {

        cartService.removeItem(getCustomerId(authentication), variantId);
        redirectAttributes.addFlashAttribute("message", "Đã xóa sản phẩm khỏi giỏ hàng");
        return "redirect:/gio-hang";
    }

    // GET: /gio-hang/thanh-toan - Hiển thị trang điền thông tin đặt hàng (Checkout)
    @GetMapping("/thanh-toan")
    public String viewCheckout(Model model, Authentication authentication) {
        Integer customerId = getCustomerId(authentication);
        Cart cart = cartService.getCart(customerId);
        // Nếu giỏ hàng trống, quay lại trang giỏ hàng
        if (cart.getDetails() == null || cart.getDetails().isEmpty()) {
            return "redirect:/gio-hang";
        }
        
        Customer customer = customerService.findById(customerId);
        if (customer == null) {
            throw new RuntimeException("Không tìm thấy khách hàng");
        }
                
        model.addAttribute("cart", cart);
        model.addAttribute("customer", customer);
        return "pages/home/checkout";
    }

    // POST: /gio-hang/thanh-toan - Xử lý đặt hàng và thanh toán
    @PostMapping("/thanh-toan")
    public String processCheckout(
            @RequestParam String fullName,
            @RequestParam String phone,
            @RequestParam String address,
            Authentication authentication,
            RedirectAttributes redirectAttributes) {
        try {
            Integer customerId = getCustomerId(authentication);
            // Gọi OrderService để xử lý đặt đơn hàng, trừ kho, xóa giỏ hàng
            orderService.placeOrder(customerId, fullName, phone, address);
            redirectAttributes.addFlashAttribute("message", "Đặt hàng thành công! Đơn hàng của bạn đang được xử lý.");
            return "redirect:/";
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("error", e.getMessage());
            return "redirect:/gio-hang/thanh-toan";
        }
    }

    // Phương thức trợ giúp: Lấy mã ID khách hàng dựa trên thông tin phiên đăng nhập
    private Integer getCustomerId(Authentication authentication) {
        return customerService.findByEmail(authentication.getName())
                .orElseThrow(() -> new RuntimeException("Không tìm thấy khách hàng"))
                .getId();
    }
}
