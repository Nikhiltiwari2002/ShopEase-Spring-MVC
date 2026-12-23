package com.ecommerce.dao;

import java.util.List;
import java.util.Map;

public interface DashboardDao {
    int getTotalOrders(int customerId);
    int pendingOrders(int customerId);
    int getWishListItems(int customerId);
    int getCartItems(int customerId);
    List<Map<String,Object>> getRecentOrders(int customerId);
}
