package com.example.__LeThanhTai.Service;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.example.__LeThanhTai.Entity.Cart;
import com.example.__LeThanhTai.Entity.CartDetail;
import com.example.__LeThanhTai.Entity.Order;
import com.example.__LeThanhTai.Entity.OrderItem;
import com.example.__LeThanhTai.Entity.ProductVariant;
import com.example.__LeThanhTai.Repository.OrderRepository;
import com.example.__LeThanhTai.Repository.ProductVariantRepository;

import lombok.RequiredArgsConstructor;

@Service
@RequiredArgsConstructor
public class OrderService {

    private final CartService cartService;
    private final OrderRepository orderRepository;
    private final ProductVariantRepository variantRepository;

    @Transactional
    public Order placeOrder(Integer customerId, String fullName, String phone, String address) {
        // 1. Lấy giỏ hàng của khách hàng
        Cart cart = cartService.getCart(customerId);
        if (cart.getDetails() == null || cart.getDetails().isEmpty()) {
            throw new RuntimeException("Giỏ hàng trống, không thể đặt hàng!");
        }

        // 2. Kiểm tra tồn kho của từng biến thể trong giỏ
        for (CartDetail item : cart.getDetails()) {
            ProductVariant variant = variantRepository.findById(item.getVariantId())
                    .orElseThrow(() -> new RuntimeException("Sản phẩm " + item.getName() + " không còn tồn tại!"));
            if (variant.getStock() < item.getQuantity()) {
                throw new RuntimeException("Sản phẩm " + item.getName() + " chỉ còn " + variant.getStock() + " sản phẩm trong kho. Vui lòng cập nhật số lượng!");
            }
        }

        // 3. Tạo đơn hàng Order
        Order order = new Order();
        order.setCustomerId(customerId);
        order.setFullName(fullName);
        order.setPhone(phone);
        order.setAddress(address);
        order.setTotalPrice(cart.getTotalPrice());
        order.setStatus("PENDING");
        order.setCreatedAt(LocalDateTime.now());
        
        List<OrderItem> orderItems = new ArrayList<>();
        for (CartDetail item : cart.getDetails()) {
            OrderItem orderItem = new OrderItem();
            orderItem.setOrder(order);
            orderItem.setVariantId(item.getVariantId());
            orderItem.setName(item.getName());
            orderItem.setPrice(item.getPrice());
            orderItem.setQuantity(item.getQuantity());
            orderItem.setTotal(item.getTotal());
            orderItem.setImage(item.getImage());
            orderItems.add(orderItem);

            // Trừ tồn kho
            ProductVariant variant = variantRepository.findById(item.getVariantId()).get();
            variant.setStock(variant.getStock() - item.getQuantity());
            variantRepository.save(variant);
        }
        order.setItems(orderItems);

        // Lưu đơn hàng
        Order savedOrder = orderRepository.save(order);

        // 4. Xóa sạch giỏ hàng
        cartService.clearCart(customerId);

        return savedOrder;
    }
}
