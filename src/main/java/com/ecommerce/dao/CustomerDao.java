package com.ecommerce.dao;

import com.ecommerce.entity.Customer;

import java.util.List;

public interface CustomerDao {
    boolean saveCustomer(Customer customer);
    Customer findById(Integer id);
    Customer findByEmail(String email);
    List<Customer> findAll();
    boolean updateCustomer(Customer customer);
    boolean deleteById(Integer id);

}
