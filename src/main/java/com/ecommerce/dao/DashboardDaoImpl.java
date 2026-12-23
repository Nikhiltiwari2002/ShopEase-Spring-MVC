package com.ecommerce.dao;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Map;

@Repository
public class DashboardDaoImpl implements DashboardDao {
    private final JdbcTemplate jdbcTemplate;
    public DashboardDaoImpl(JdbcTemplate jdbcTemplate) {
        this.jdbcTemplate = jdbcTemplate;
    }
    @Override
    public int getTotalOrders(int customerId){
        String sql = "SELECT COUNT(*) FROM ORDERS WHERE CUSTOMER_ID = ?";
        Integer totalOrders = jdbcTemplate.queryForObject(sql,Integer.class,customerId);
        return totalOrders != null ? totalOrders: 0;
    }

    @Override
    public int pendingOrders(int customerId) {
        String sql = "SELECT COUNT(*) FROM ORDERS WHERE CUSTOMER_ID = ? AND ORDER_STATUS = 'PENDING'";
        Integer pendingOrders = jdbcTemplate.queryForObject(sql,Integer.class,customerId);
        return pendingOrders != null ? pendingOrders: 0;
    }

    @Override
    public int getWishListItems(int customerId) {
        String sql = "SELECT COUNT(*) FROM WISHLIST WHERE CUSTOMER_ID = ?";
        Integer wishListItems = jdbcTemplate.queryForObject(sql,Integer.class,customerId);
        return wishListItems != null ? wishListItems : 0;
    }

    @Override
    public int getCartItems(int customerId) {
        String sql = "SELECT COUNT(*) FROM CART WHERE CUSTOMER_ID = ?";
        Integer cartItems = jdbcTemplate.queryForObject(sql,Integer.class,customerId);
        return cartItems != null ? cartItems: 0;
    }

    @Override
    public List<Map<String, Object>> getRecentOrders(int customerId) {
        String sql = "SELECT ORDER_ID,ORDER_DATE,TOTAL_AMOUNT,ORDER_STATUS FROM ORDERS WHERE CUSTOMER_ID = ? ORDER BY ORDER_DATE DESC FETCH FIRST 5 ROWS ONLY";
        return jdbcTemplate.queryForList(sql,customerId);
    }
}
