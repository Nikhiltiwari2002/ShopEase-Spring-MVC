
package com.ecommerce.service;

import com.ecommerce.config.RootConfig;
import com.ecommerce.entity.Customer;
import com.ecommerce.exception.CustomerAlreadyExistsException;
import com.ecommerce.exception.InvalidCredentialsException;
import org.springframework.context.annotation.AnnotationConfigApplicationContext;

public class CustomerServiceTest {

    public static void main(String[] args) {

        try (AnnotationConfigApplicationContext context =
                     new AnnotationConfigApplicationContext(RootConfig.class)) {

            CustomerService customerService =
                    context.getBean(CustomerService.class);

            // 1. Register a new customer
            Customer customer = new Customer(
                    "Nikhil",
                    "Tiwari",
                    "nikhil.test@example.com",
                    "Nikhil@123",
                    "9876543210",
                    "Hyderabad"
            );

            try {
                boolean saved = customerService.saveCustomer(customer);
                System.out.println("Customer saved: " + saved);

                // 2. Verify BCrypt password hashing
                System.out.println("Stored password: " + customer.getPassword());

            } catch (CustomerAlreadyExistsException e) {
                System.out.println("Registration: " + e.getMessage());
            }

            // 3. Login with correct credentials
            try {
                Customer loggedInCustomer = customerService.login(
                        "nikhil.test@example.com",
                        "Nikhil@123"
                );

                System.out.println("Login successful: "
                        + loggedInCustomer.getFirstName());

            } catch (InvalidCredentialsException e) {
                System.out.println("Login failed: " + e.getMessage());
            }

            // 4. Login with incorrect password
            try {
                customerService.login(
                        "nikhil.test@example.com",
                        "WrongPassword"
                );

                System.out.println("Login successful");

            } catch (InvalidCredentialsException e) {
                System.out.println("Login failed: " + e.getMessage());
            }

            // 5. Login with an unregistered email
            try {
                customerService.login(
                        "unknown@example.com",
                        "Nikhil@123"
                );

                System.out.println("Login successful");

            } catch (InvalidCredentialsException e) {
                System.out.println("Login failed: " + e.getMessage());
            }
        }
    }
}
