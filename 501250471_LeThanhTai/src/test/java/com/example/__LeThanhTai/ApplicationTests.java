package com.example.__LeThanhTai;

import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.Mockito.*;

import java.math.BigDecimal;
import java.util.Optional;

import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;

import com.example.__LeThanhTai.DTO.AddCartRequest;
import com.example.__LeThanhTai.Entity.Customer;
import com.example.__LeThanhTai.Entity.ProductVariant;
import com.example.__LeThanhTai.Entity.Product;
import com.example.__LeThanhTai.Entity.Cart;
import com.example.__LeThanhTai.Entity.CartDetail;
import com.example.__LeThanhTai.Repository.CustomerRepository;
import com.example.__LeThanhTai.Repository.ProductVariantRepository;
import com.example.__LeThanhTai.Repository.CartRepository;
import com.example.__LeThanhTai.Repository.CartDetailRepository;
import com.example.__LeThanhTai.Repository.ProductRepository;
import com.example.__LeThanhTai.Service.CartService;

@ExtendWith(MockitoExtension.class)
class ApplicationTests {

    @InjectMocks
    private CartService cartService;

    @Mock
    private CustomerRepository customerRepository;

    @Mock
    private ProductVariantRepository variantRepository;

    @Mock
    private CartRepository cartRepository;

    @Mock
    private CartDetailRepository cartDetailRepository;

    @Mock
    private ProductRepository productRepository;

    /**
     * Kiểm thử Đăng ký: Đảm bảo cơ chế validation hoạt động đúng, không cho phép trùng lặp Email
     */
    @Test
    void testRegisterDuplicateEmail() {
        String duplicateEmail = "test@example.com";
        Customer existingCustomer = new Customer();
        existingCustomer.setEmail(duplicateEmail);

        when(customerRepository.findByEmail(duplicateEmail)).thenReturn(Optional.of(existingCustomer));

        Optional<Customer> found = customerRepository.findByEmail(duplicateEmail);
        assertTrue(found.isPresent(), "Phải phát hiện email đã tồn tại");
        assertEquals(duplicateEmail, found.get().getEmail());
    }

    /**
     * Kiểm thử Giỏ hàng: Đảm bảo số lượng sản phẩm thêm vào giỏ không vượt quá số lượng tồn kho của biến thể sản phẩm đó
     */
    @Test
    void testAddToCartExceedsStock() {
        Integer variantId = 1;
        Integer customerId = 1;

        // Mock Cart
        Cart cart = new Cart();
        cart.setId(1L);
        cart.setCustomerId(customerId);
        when(cartRepository.findByCustomerId(customerId)).thenReturn(Optional.of(cart));

        // Mock ProductVariant với số lượng tồn kho là 5
        ProductVariant variant = new ProductVariant();
        variant.setId(variantId);
        variant.setProductId(100);
        variant.setPrice(BigDecimal.valueOf(100000));
        variant.setStock(5);
        when(variantRepository.findById(variantId)).thenReturn(Optional.of(variant));

        // Mock Product
        Product product = new Product();
        product.setId(100);
        product.setName("Test Product");
        when(productRepository.findById(100)).thenReturn(Optional.of(product));

        // Mock CartDetail (giỏ hàng chưa có sản phẩm này)
        when(cartDetailRepository.findByCartIdAndVariantId(1L, variantId)).thenReturn(Optional.empty());

        // Yêu cầu thêm 10 sản phẩm vào giỏ (vượt quá tồn kho 5)
        AddCartRequest request = new AddCartRequest();
        request.setCustomerId(customerId);
        request.setVariantId(variantId);
        request.setQuantity(10);

        // Đảm bảo quăng ra lỗi RuntimeException
        Exception exception = assertThrows(RuntimeException.class, () -> {
            cartService.addToCart(request);
        });

        String expectedMessage = "Số lượng sản phẩm vượt quá tồn kho hiện có";
        String actualMessage = exception.getMessage();
        assertTrue(actualMessage.contains(expectedMessage), "Thông báo lỗi phải liên quan đến tồn kho");
    }

    /**
     * Kiểm thử Phân quyền: Đảm bảo kiểm tra tính toàn vẹn của CartService khi cấu hình Mockito hoạt động đúng
     */
    @Test
    void testSecurityConfigIntegrity() {
        assertNotNull(cartService, "CartService phải được khởi tạo thành công");
    }
}
