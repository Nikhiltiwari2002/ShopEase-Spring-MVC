package com.ecommerce.dao;

import com.ecommerce.entity.Customer;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.List;

@Repository
public class CustomerDaoImpl implements CustomerDao {
    private final JdbcTemplate jdbcTemplate;

    public CustomerDaoImpl(JdbcTemplate jdbcTemplate) {
        this.jdbcTemplate = jdbcTemplate;
    }

    @Override
    public boolean saveCustomer(Customer customer) {
        String sql = "insert into customers(FIRST_NAME,LAST_NAME,EMAIL,PASSWORD,PHONE,ADDRESS) values(?,?,?,?,?,?)";

        int rowAffected = jdbcTemplate.update(
                sql,
                customer.getFirstName(),
                customer.getLastName(),
                customer.getEmail(),
                customer.getPassword(),
                customer.getPhone(),
                customer.getAddress()
                );

        return rowAffected > 0;
    }

    @Override
    public Customer findById(Integer id) {
        String sql = "SELECT * FROM CUSTOMERS WHERE CUSTOMER_ID = ?";
        return jdbcTemplate.queryForObject(sql,this::mapCustomer,id);
    }

    @Override
    public Customer findByEmail(String email) {
        String sql = "SELECT * FROM CUSTOMERS WHERE EMAIL = ?";
        return jdbcTemplate.queryForObject(sql,this::mapCustomer,email);
    }

    @Override
    public List<Customer> findAll() {
        String sql = "SELECT * FROM CUSTOMERS";
        return jdbcTemplate.query(sql,this::mapCustomer);
    }

    @Override
    public boolean updateCustomer(Customer customer) {
        String sql = "UPDATE CUSTOMERS SET FIRST_NAME = ?,LAST_NAME= ? , EMAIL = ? , PASSWORD = ? , PHONE = ? , ADDRESS = ? WHERE CUSTOMER_ID = ?";
        int rowAffected =  jdbcTemplate.update(
                sql,
                customer.getFirstName(),
                customer.getLastName(),
                customer.getEmail(),
                customer.getPassword(),
                customer.getPhone(),
                customer.getAddress(),
                customer.getCustomerId()
                );
        return rowAffected > 0;
    }

    @Override
    public boolean deleteById(Integer id) {
        String sql = "DELETE FROM CUSTOMERS WHERE CUSTOMER_ID = ?";
        int rowAffected = jdbcTemplate.update(sql,id);
        return rowAffected > 0;
    }

    private Customer mapCustomer(ResultSet rs, int rowNum) throws SQLException {
        Customer customer = new Customer();
        customer.setCustomerId(rs.getInt("CUSTOMER_ID"));
        customer.setFirstName(rs.getString("FIRST_NAME"));
        customer.setLastName(rs.getString("LAST_NAME"));
        customer.setEmail(rs.getString("EMAIL"));
        customer.setPassword(rs.getString("PASSWORD"));
        customer.setPhone(rs.getString("PHONE"));
        customer.setAddress(rs.getString("ADDRESS"));
        return customer;
    }
}
