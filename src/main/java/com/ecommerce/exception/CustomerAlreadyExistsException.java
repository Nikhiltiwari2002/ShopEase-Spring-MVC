package com.ecommerce.exception;

import com.ecommerce.entity.Customer;

public class CustomerAlreadyExistsException extends RuntimeException{
    private final Customer customer;

    public CustomerAlreadyExistsException(String message, Customer customer){
        super(message);
        this.customer = customer;
    }

    public Customer getCustomer() {
        return customer;
    }
}

