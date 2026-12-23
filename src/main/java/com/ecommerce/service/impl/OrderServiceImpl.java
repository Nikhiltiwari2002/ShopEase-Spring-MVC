package com.ecommerce.service.impl;

import com.ecommerce.dao.OrderDao;
import com.ecommerce.service.OrderService;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Map;

@Service
public class OrderServiceImpl implements OrderService {

    private final OrderDao orderDao;

    public OrderServiceImpl(OrderDao orderDao) {
        this.orderDao = orderDao;
    }

    @Override
    public List<Map<String,Object>> getOrdersByCustomerId(int customerId) {
        return orderDao.getOrdersByCustomerId(customerId);
    }

    @Override
    public Map<String, Object> getOrderDetails(int orderId, int customerId) {
        return orderDao.getOrderDetails(orderId, customerId);
    }

    @Override
    public List<Map<String, Object>> getOrderItemsByOrderId(int orderId) {
        return orderDao.getOrderItemsByOrderId(orderId);
    }

    @Override
    public List<Map<String, Object>> getAllOrders() {
        return orderDao.getAllOrders();
    }
}