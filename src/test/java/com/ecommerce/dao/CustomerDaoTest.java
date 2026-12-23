package com.ecommerce.dao;

import com.ecommerce.config.RootConfig;
import com.ecommerce.entity.Customer;
import org.springframework.context.annotation.AnnotationConfigApplicationContext;

public class CustomerDaoTest {

    public static void main(String[] args) {

        try (AnnotationConfigApplicationContext context =
                     new AnnotationConfigApplicationContext(RootConfig.class)) {

            CustomerDao customerDao = context.getBean(CustomerDao.class);

            // 1. Save customer
            Customer customer = new Customer(
                    "Rahul",
                    "Sharma",
                    "rahul.test@example.com",
                    "temporary-hash",
                    "9876543210",
                    "Hyderabad"
            );

            boolean saved = customerDao.saveCustomer(customer);
            System.out.println("Customer Saved: " + saved);

            // 2. Find customer by email
            Customer savedCustomer = customerDao.findByEmail("rahul.test@example.com");

            System.out.println("Customer ID: " + savedCustomer.getCustomerId());
            System.out.println("Customer Name: " + savedCustomer.getFirstName());

            // 3. Find customer by ID
            Customer foundCustomer = customerDao.findById(savedCustomer.getCustomerId());
            System.out.println("Found Customer: " + foundCustomer);

            // 4. Find all customers
            System.out.println("Total Customers: " + customerDao.findAll().size());

            // 5. Update customer
            foundCustomer.setFirstName("Rahul Updated");
            boolean updated = customerDao.updateCustomer(foundCustomer);
            System.out.println("Customer Updated: " + updated);

            // 6. Delete customer
            boolean deleted = customerDao.deleteById(foundCustomer.getCustomerId());
            System.out.println("Customer Deleted: " + deleted);
        }
    }
}