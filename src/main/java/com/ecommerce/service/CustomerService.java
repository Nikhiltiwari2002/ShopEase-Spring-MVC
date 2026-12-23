package com.ecommerce.service;

import com.ecommerce.entity.Customer;

import java.util.List;

public interface CustomerService {
    Customer login(String email, String password);
    boolean saveCustomer(Customer customer);
    Customer findById(Integer id);
    Customer findByEmail(String email);
    List<Customer> findAll();
    boolean updateCustomer(Customer customer);
    boolean deleteById(Integer id);

}
