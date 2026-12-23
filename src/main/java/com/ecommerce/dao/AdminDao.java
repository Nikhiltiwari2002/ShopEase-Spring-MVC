package com.ecommerce.dao;

import com.ecommerce.entity.Admin;

public interface AdminDao {

    Admin findByUsername(String username);

}
