package com.ecommerce.service.impl;

import com.ecommerce.dao.CustomerDao;
import com.ecommerce.entity.Customer;
import com.ecommerce.exception.CustomerAlreadyExistsException;
import com.ecommerce.exception.CustomerNotFoundException;
import com.ecommerce.exception.InvalidCredentialsException;
import com.ecommerce.service.CustomerService;
import org.springframework.dao.EmptyResultDataAccessException;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class CustomerServiceImpl implements CustomerService {
    private final PasswordEncoder passwordEncoder;
    private final CustomerDao customerDao;

    public CustomerServiceImpl(CustomerDao customerDao, PasswordEncoder passwordEncoder) {
        this.customerDao = customerDao;
        this.passwordEncoder = passwordEncoder;
    }


    @Override
    public Customer login(String email, String password) {
        if (email == null || email.isBlank()||password == null || password.isBlank()) {
           throw new IllegalArgumentException("Email or password are required");
        }
        try {
            Customer customer = customerDao.findByEmail(email);
            if (!passwordEncoder.matches(password, customer.getPassword())) {
                throw new InvalidCredentialsException("Invalid email or password");
            }
            return customer;
        }catch (EmptyResultDataAccessException e){
            throw new InvalidCredentialsException("Invalid email or password");
        }
    }

    @Override
    public boolean saveCustomer(Customer customer) {
        if(customer == null||customer.getEmail()==null||customer.getEmail().isBlank()){
            throw new IllegalArgumentException("Invalid customer details");
        }

        if(customer.getPassword()==null||customer.getPassword().isBlank()){
            throw new IllegalArgumentException("password cannot be empty");
        }

        try {
            customerDao.findByEmail(customer.getEmail());

            throw new CustomerAlreadyExistsException("Email already registered. please use another email",customer);

        }catch (EmptyResultDataAccessException e){
            customer.setPassword(passwordEncoder.encode(customer.getPassword()));
            return customerDao.saveCustomer(customer);
        }
    }

    @Override
    public Customer findById(Integer id) {
        if(id == null || id <=0){
            throw new IllegalArgumentException("Invalid customer id");
        }
        try {
            return customerDao.findById(id);
        }catch (EmptyResultDataAccessException e){
            throw new CustomerNotFoundException("customer does not exist with ID : "+id);
        }
    }

    @Override
    public Customer findByEmail(String email) {
        if(email == null || email.isBlank()){
            throw new IllegalArgumentException("Please enter valid email");
        }
        try {
            return customerDao.findByEmail(email);
        }catch (EmptyResultDataAccessException e) {
            throw new CustomerNotFoundException("customer does not exist with email : " + email);
        }
    }

    @Override
    public List<Customer> findAll() {
        return customerDao.findAll();
    }

    @Override
    public boolean updateCustomer(Customer customer) {
        if(customer == null || customer.getEmail()==null||customer.getCustomerId()==null||customer.getCustomerId() <=0||customer.getEmail().isBlank()){
            throw new IllegalArgumentException("Invalid customer details");
        }
        try {
            customerDao.findById(customer.getCustomerId());
            return customerDao.updateCustomer(customer);
        }catch (EmptyResultDataAccessException e){
            throw new CustomerNotFoundException("customer does not exist with ID : "+customer.getCustomerId());
        }
    }

    @Override
    public boolean deleteById(Integer id) {
        if(id == null || id <=0){
            throw new IllegalArgumentException("Invalid customer id");
        }

        try {
            customerDao.findById(id);
            return customerDao.deleteById(id);
        }catch (EmptyResultDataAccessException e){
            throw new CustomerNotFoundException("customer does not exist with ID : "+id);
        }
    }
}
