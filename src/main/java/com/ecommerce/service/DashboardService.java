package com.ecommerce.service;

import java.util.List;
import java.util.Map;

public interface DashboardService {
    int getTotalOrders(int customerId);
    int getpendingOrders(int customerId);
    int getWishListItems(int customerId);
    int getCartItems(int customerId);
    List<Map<String,Object>> getRecentOrders(int customerId);
}
