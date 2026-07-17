package com.example.__LeThanhTai.DTO;

import lombok.Data;

@Data
public class RegisterRequest {

    private String fullName;

    private String username;

    private String passwordHash;
}

