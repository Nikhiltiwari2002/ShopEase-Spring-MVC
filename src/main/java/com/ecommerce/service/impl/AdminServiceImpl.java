package com.ecommerce.service.impl;

import com.ecommerce.entity.Admin;

public interface AdminServiceImpl {

    Admin findByUsername(String username);

    boolean authenticate(String username, String password);

}
