package com.ecommerce.exception;

import com.ecommerce.entity.Customer;
import org.springframework.validation.BeanPropertyBindingResult;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.ControllerAdvice;
import org.springframework.web.bind.annotation.ExceptionHandler;
import org.springframework.web.servlet.ModelAndView;

@ControllerAdvice
public class GlobalExceptionHandler {

    @ExceptionHandler(value = CustomerAlreadyExistsException.class)
    public ModelAndView handleCostumerAlreadyExists(CustomerAlreadyExistsException ex) {
        Customer customer = ex.getCustomer();
        BindingResult bindingResult = new BeanPropertyBindingResult(customer, "customer");
        bindingResult.rejectValue("email","customer.email.exist",ex.getMessage());
        ModelAndView modelAndView = new ModelAndView("register");
        modelAndView.addObject("customer", customer);
        modelAndView.addObject(BindingResult.MODEL_KEY_PREFIX+"customer", bindingResult);
        return modelAndView;
    }

    @ExceptionHandler(value = InvalidCredentialsException.class)
    public ModelAndView HandleInvalidCredentials(InvalidCredentialsException ex) {
        ModelAndView modelAndView = new ModelAndView("login");
       modelAndView.addObject("errorMessage", ex.getMessage());
       return modelAndView;
    }
}
