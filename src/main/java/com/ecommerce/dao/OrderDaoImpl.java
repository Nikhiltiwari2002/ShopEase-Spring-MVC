package com.ecommerce.dao;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Map;

@Repository
public class OrderDaoImpl implements OrderDao {
    private final JdbcTemplate jdbcTemplate;

    public OrderDaoImpl(JdbcTemplate jdbcTemplate) {
        this.jdbcTemplate = jdbcTemplate;
    }

    @Override
    public List<Map<String, Object>> getOrdersByCustomerId(int customerId) {
        String sql ="SELECT ORDER_ID,ORDER_DATE,TOTAL_AMOUNT,ORDER_STATUS,PAYMENT_STATUS FROM ORDERS WHERE CUSTOMER_ID = ? ORDER BY ORDER_DATE DESC";
        return jdbcTemplate.queryForList(sql,customerId);
    }

    @Override
    public Map<String, Object> getOrderDetails(int orderId, int customerId) {

        String sql = "SELECT * FROM ORDERS WHERE ORDER_ID = ? AND CUSTOMER_ID = ?";

        List<Map<String, Object>> result = jdbcTemplate.queryForList(sql, orderId, customerId);

        return result.isEmpty() ? null : result.get(0);
    }

    @Override
    public List<Map<String, Object>> getOrderItemsByOrderId(int orderId) {

        String sql = """
            SELECT
                OI.ORDER_ITEM_ID,
                OI.PRODUCT_ID,
                P.PRODUCT_NAME,
                P.IMAGE_URL,
                OI.QUANTITY,
                OI.UNIT_PRICE,
                (OI.QUANTITY * OI.UNIT_PRICE) AS LINE_TOTAL
            FROM ORDER_ITEMS OI
            JOIN PRODUCTS P ON OI.PRODUCT_ID = P.PRODUCT_ID
            WHERE OI.ORDER_ID = ?
            ORDER BY OI.ORDER_ITEM_ID
            """;

        return jdbcTemplate.queryForList(sql, orderId);
    }

    @Override
    public List<Map<String, Object>> getAllOrders() {

        String sql = """
            SELECT
                ORDER_ID,
                CUSTOMER_ID,
                ORDER_DATE,
                TOTAL_AMOUNT,
                ORDER_STATUS,
                PAYMENT_STATUS
            FROM ORDERS
            ORDER BY ORDER_DATE DESC
            """;

        return jdbcTemplate.queryForList(sql);
    }

}
