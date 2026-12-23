package com.ecommerce.service.impl;

import com.ecommerce.dao.DashboardDaoImpl;
import com.ecommerce.service.DashboardService;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Map;

@Service
public class DashboardImpl implements DashboardService {
    private final DashboardDaoImpl dashboardDao;
    public DashboardImpl(DashboardDaoImpl dashboardDao) {
        this.dashboardDao = dashboardDao;
    }
    @Override
    public int getTotalOrders(int customerId) {
       return dashboardDao.getTotalOrders(customerId);
    }

    @Override
    public int getpendingOrders(int customerId) {
        return dashboardDao.pendingOrders(customerId);
    }

    @Override
    public int getWishListItems(int customerId) {
        return dashboardDao.getWishListItems(customerId);
    }

    @Override
    public int getCartItems(int customerId) {
        return dashboardDao.getCartItems(customerId);
    }

    @Override
    public List<Map<String, Object>> getRecentOrders(int customerId) {
        return dashboardDao.getRecentOrders(customerId);
    }
}
