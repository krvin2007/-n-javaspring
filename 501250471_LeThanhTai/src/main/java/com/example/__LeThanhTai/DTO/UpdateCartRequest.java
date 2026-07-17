package com.example.__LeThanhTai.DTO;

import java.math.BigDecimal;

import lombok.Data;

@Data
public class UpdateCartRequest {
    
    private Integer customerId;

    private Integer variantId;

    private Integer quantity;

    private BigDecimal price;
}

