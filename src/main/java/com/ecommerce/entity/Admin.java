package com.ecommerce.entity;

import lombok.Data;
import lombok.NoArgsConstructor;

import java.sql.Timestamp;

@Data
@NoArgsConstructor
public class Admin {
    private int adminId;
    private String adminName;
    private String username;
    private String email;
    private String password;
    private String status;
    private Timestamp createdAt;

}
