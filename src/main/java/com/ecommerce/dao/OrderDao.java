package com.ecommerce.dao;

import java.util.List;
import java.util.Map;

public interface OrderDao {

    List<Map<String, Object>> getOrdersByCustomerId(int customerId);

    Map<String, Object> getOrderDetails(int orderId, int customerId);

    List<Map<String, Object>> getOrderItemsByOrderId(int orderId);

    List<Map<String, Object>> getAllOrders();
}