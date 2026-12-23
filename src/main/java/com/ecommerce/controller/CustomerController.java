package com.ecommerce.controller;

import com.ecommerce.entity.Customer;
import com.ecommerce.service.CustomerService;
import com.ecommerce.service.DashboardService;
import com.ecommerce.service.OrderService;
import jakarta.servlet.http.HttpSession;
import jakarta.validation.Valid;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;

@Controller
public class CustomerController {
    private final CustomerService customerService;
    private final DashboardService dashboardService;
    private final OrderService orderService;
    public CustomerController(CustomerService customerService, DashboardService dashboardService,OrderService orderService) {
        this.customerService = customerService;
        this.dashboardService = dashboardService;
        this.orderService = orderService;
    }

    @RequestMapping(value = "/register", method = RequestMethod.GET)
    public String registerCustomer(Model model) {

        model.addAttribute("customer", new Customer());

        return "register";
    }

    @RequestMapping(value = "/register", method = RequestMethod.POST)
    public String registerCustomer(
            @Valid @ModelAttribute("customer") Customer customer,
            BindingResult bindingResult) {

        if (bindingResult.hasErrors()) {
            return "register";
        }
        customerService.saveCustomer(customer);

        return "redirect:/login";
    }

    @RequestMapping("/login")
    public String showLoginPage(){
        return "login";
    }

    @RequestMapping(value = "/login", method = RequestMethod.POST)
    public String loginCustomer(@RequestParam("email") String email,
                                @RequestParam("password") String password, HttpSession session){
        Customer customer = customerService.login(email, password);
        session.setAttribute("loggedInCustomerId", customer.getCustomerId());
        session.setAttribute("loggedInCustomerName", customer.getFirstName());
        session.setAttribute("loggedInCustomerEmail", customer.getEmail());
        session.setAttribute("loggedInCustomerPhone", customer.getPhone());
        session.setAttribute("showWelcomePopup",true);
        return "redirect:/home";
    }
    @RequestMapping(value = "/dismiss-welcome", method = RequestMethod.POST)
    @ResponseBody
    public void dismissWelcomePopup(HttpSession session){
        session.removeAttribute("showWelcomePopup");
    }

    @RequestMapping(value = "/logout", method = RequestMethod.GET)
    public String logoutCustomer(HttpSession session){
        session.invalidate();
        return "redirect:/login";
    }

    private boolean isCustomerLoggedIn(HttpSession session){
        return session.getAttribute("loggedInCustomerName") != null;
    }

    @RequestMapping(value = "/customer/profile",method =  RequestMethod.GET)
    public String customerProfile(HttpSession session){
        if(!isCustomerLoggedIn(session)){
            return "redirect:/login";
        }
        return "profile";
    }

    @GetMapping("/customer/orders")
    public String customerOrders(HttpSession session,Model model){

        if(!isCustomerLoggedIn(session)){
            return "redirect:/login";
        }


        Integer customerId = (Integer) session.getAttribute("loggedInCustomerId");

        List<Map<String,Object>> orders = orderService.getOrdersByCustomerId(customerId);

        int totalOrders=orders.size();
        int deliveredOrders =0;
        int activeOrders =0;

        for(Map<String,Object> order : orders){
            String orderStatus = String.valueOf(order.get("ORDER_STATUS"));

            if("DELIVERED".equalsIgnoreCase(orderStatus)){
                deliveredOrders++;
            }else if("PENDING".equalsIgnoreCase(orderStatus) || "CONFIRMED".equalsIgnoreCase(orderStatus)||"SHIPPED".equalsIgnoreCase(orderStatus)){
                activeOrders++;
            }
        }

        model.addAttribute("totalOrders",totalOrders);
        model.addAttribute("deliveredOrders", deliveredOrders);
        model.addAttribute("activeOrders", activeOrders);
        model.addAttribute("orders", orders);

        return "orders";
    }


    @GetMapping("/customer/orders/{orderId}")
    public String orderDetails(
            @PathVariable int orderId,
            HttpSession session,
            Model model) {

        if (!isCustomerLoggedIn(session)) {
            return "redirect:/login";
        }

        Integer customerId =
                (Integer) session.getAttribute("loggedInCustomerId");

        Map<String, Object> order =
                orderService.getOrderDetails(orderId, customerId);

        if (order == null) {
            return "redirect:/customer/orders";
        }

        List<Map<String, Object>> orderItems =
                orderService.getOrderItemsByOrderId(orderId);

        model.addAttribute("order", order);
        model.addAttribute("orderItems", orderItems);

        return "order-details";
    }


    @GetMapping("/cart")
    public String shoppingCart(HttpSession session){
        if(!isCustomerLoggedIn(session)){
            return "redirect:/login";
        }
        return "cart";
    }

    @GetMapping("/customer/wishlist")
    public String customerWishlist(HttpSession session){
        if(!isCustomerLoggedIn(session)){
            return "redirect:/login";
        }
        return "wishlist";
    }

    @GetMapping("/customer/addresses")
    public String customerAddresses(HttpSession session){
        if(!isCustomerLoggedIn(session)){
            return "redirect:/login";
        }
        return "address";
    }

    @GetMapping("/customer/settings")
    public String customerSettings(HttpSession session){
        if(!isCustomerLoggedIn(session)){
            return "redirect:/login";
        }
        return "settings";
    }

    @GetMapping("/customer/dashboard")
    public String customerDashboard(HttpSession session, Model model) {

        if (!isCustomerLoggedIn(session)) {
            return "redirect:/login";
        }

        Integer customerId = (Integer) session.getAttribute("loggedInCustomerId");

        int totalOrders = dashboardService.getTotalOrders(customerId);
        model.addAttribute("totalOrders", totalOrders);

        int pendingOrders = dashboardService.getpendingOrders(customerId);
        model.addAttribute("pendingOrders", pendingOrders);

        int wishlistItems = dashboardService.getWishListItems(customerId);
        model.addAttribute("wishlistItems", wishlistItems);

        int cartItems = dashboardService.getCartItems(customerId);
        model.addAttribute("cartItems", cartItems);

        List<Map<String,Object>> recentOrders = dashboardService.getRecentOrders(customerId);
        model.addAttribute("recentOrders", recentOrders);

        Customer customer =customerService.findById(customerId);
        model.addAttribute("customer", customer);

        return "dashboard";
    }

}
