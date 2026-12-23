package com.ecommerce.service;

import java.util.List;
import java.util.Map;

public interface OrderService {
    List<Map<String,Object>> getOrdersByCustomerId(int customerId);
    Map<String, Object> getOrderDetails(int orderId, int customerId);
    List<Map<String, Object>> getOrderItemsByOrderId(int orderId);
    List<Map<String, Object>> getAllOrders();
}
