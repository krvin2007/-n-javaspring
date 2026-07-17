package com.example.__LeThanhTai.DTO;

import java.math.BigDecimal;

import lombok.Data;

@Data
public class AddCartRequest {

    private Integer customerId;

    //id sản phẩm
    private Integer variantId;

    //số lượng
    private Integer quantity;

    //giá
    private BigDecimal price;
}
